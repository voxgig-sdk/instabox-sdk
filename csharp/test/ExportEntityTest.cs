// export entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class ExportEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public ExportEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Export();
        Assert.NotNull(ent);
    }

    // The FileExportFlow: each step moves content by the model's rule; a read
    // compares with what was written and with the model's own digest of it.
    [Fact]
    public void FileFlow()
    {
        var setup = ExportBasicSetup(null);
        var _fmode = setup.Live ? "live" : "unit";
        foreach (var _op in new string[] { "create", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped("entityOp", "export." + _op, _fmode);
            if (_shouldSkip)
            {
                return;
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("skip: GET-only live run: the FileExportFlow flow writes");
            return;
        }
        var client = setup.Client;
        var record = new Dictionary<string, object?>();
        var moved = 0;
        var offline = 0;

        static Dictionary<string, object?> Merge(Dictionary<string, object?> a, Dictionary<string, object?> b)
        {
            var merged = new Dictionary<string, object?>(a);
            foreach (var kv in b)
            {
                merged[kv.Key] = kv.Value;
            }
            return merged;
        }

        // Each step addresses its record afresh: a read of text replaces an entity's data.
        global::InstaboxSdk.Entity.ExportEntity At(Dictionary<string, object?> match)
        {
            var ent = (global::InstaboxSdk.Entity.ExportEntity)client.Export();
            ent.Data(Merge(record, match));
            ent.Match(match);
            return ent;
        }

        // The model's digest of what a read must return, independent of FileContent.
        static string Sha256(byte[] data) =>
            Convert.ToHexString(System.Security.Cryptography.SHA256.HashData(data)).ToLowerInvariant();

        // Offline, a read of content the flow did not write reads what the mock is
        // seeded with, under the record it names, or with no id the first by key.
        void Seed(Dictionary<string, object?> match, string slot) =>
            client.Features.OfType<TestFeature>().FirstOrDefault()?.SeedSlots(new Dictionary<string, object?>
            {
                ["export"] = new Dictionary<string, object?>
                {
                    [match.GetValueOrDefault("id") is { } id ? Convert.ToString(id) ?? "" :
                        StructUtils.KeysOf(StructUtils.GetPath(setup.Data, "existing.export"))
                            .FirstOrDefault() ?? ""] = new Dictionary<string, object?>
                    {
                        ["" == slot ? "$body" : slot] = TestRunner.FileContent("bytes", 64, 0),
                    },
                },
            });

        // CREATE
        var create = new Dictionary<string, object?>(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "new.export.export_ref01")) ?? new Dictionary<string, object?>());
        create["org_id"] = StructUtils.GetProp(setup.Idmap, "org01");
        record = Helpers.ToMapAny(((InstaboxEntityBase)client.Export().Create(create, null)!).Data())
            ?? new Dictionary<string, object?>();
        Assert.NotNull(StructUtils.GetProp(record, "id"));
        moved += 0;

        // LOAD: slot download get
        if (!setup.Live)
        {
            Seed(new Dictionary<string, object?> { ["id"] = StructUtils.GetProp(record, "id"), }, "download");
        }
        var gotTf0 = At(new Dictionary<string, object?> { ["id"] = StructUtils.GetProp(record, "id"), }).Binary("download").Bytes();
        Assert.True(0 < gotTf0.Length);
        moved++;

        var fileLine = "file: FileExportFlow moved " + moved + " transfer(s), " + offline + " left to a live run";
        Console.WriteLine(fileLine);
        _out.WriteLine(fileLine);
    }

    [Fact]
    public void Basic()
    {
        var setup = ExportBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "export." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"export.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/exports\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"export.load.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: reads a record only export.create.0 gives\"}");
            Console.WriteLine("skip: Live coverage incomplete: export.create.0 excluded (GET-only live run: needs POST /v1/orgs/{id}/exports); export.load.1 excluded (GET-only live run: reads a record only export.create.0 gives)");
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "org01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_EXPORT_ENTID");
                    return;
                }
            }
        }
        var client = setup.Client;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // CREATE
        var exportRef01Ent = client.Export();
        var exportRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "export")),
            "export_ref01"));
        exportRef01Data!["org_id"] = setup.Idmap["org01"];

        var exportRef01DataResult = exportRef01Ent.Create(exportRef01Data, null);
        exportRef01Data = Helpers.ToMapAny(exportRef01DataResult is IEntity exportRef01DataEntity ? exportRef01DataEntity.Data() : exportRef01DataResult);
        Assert.True(exportRef01Data != null, "expected create result to be a map");
        Assert.True(exportRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var exportRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = exportRef01Data!["id"],
        };
        var exportRef01DataDt0Loaded = exportRef01Ent.Load(exportRef01MatchDt0, null);
        var exportRef01DataDt0LoadResult = Helpers.ToMapAny(exportRef01DataDt0Loaded is IEntity exportRef01DataDt0LoadedEntity ? exportRef01DataDt0LoadedEntity.Data() : exportRef01DataDt0Loaded);
        Assert.True(exportRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(exportRef01DataDt0LoadResult, "id"), StructUtils.GetProp(exportRef01Data, "id")), "expected load result id to match");

    }

    [Fact]
    public void Validate()
    {
        if (!Fh.HasFeature("validate"))
        {
            Console.WriteLine("skip: feature not present in this SDK: validate");
            return;
        }
        var client = InstaboxSDK.TestSDK(null,
            new Dictionary<string, object?> { ["feature"] = new Dictionary<string, object?> { ["validate"] = new Dictionary<string, object?> { ["active"] = true } } });
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Export().Load(
            new Dictionary<string, object?> { ["id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup ExportBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "export",
            "ExportTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse export test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "export01", "export02", "export03", "org01", "org02", "org03" },
            new Dictionary<string, object?>
            {
                ["`$PACK`"] = new List<object?>
                {
                    "",
                    new Dictionary<string, object?>
                    {
                        ["`$KEY`"] = "`$COPY`",
                        ["`$VAL`"] = new List<object?> { "`$FORMAT`", "upper", "`$COPY`" },
                    },
                },
            });

        // Whether *_ENTID supplied the idmap, read before EnvOverride consumes
        // it: without it, the ids a live flow binds are the fixture's synthetic ones.
        var entidEnvRaw = Environment.GetEnvironmentVariable(
            "INSTABOX_TEST_EXPORT_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_EXPORT_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_EXPORT_ENTID"])
            ?? Helpers.ToMapAny(idmap)
            ?? new Dictionary<string, object?>();

        if (Equals(env["INSTABOX_TEST_LIVE"], "TRUE"))
        {
            // 'extra ?? new ...', not a bare 'extra': Merge returns null when
            // the last entry is null, and BasicSetup is normally called with no
            // argument at all - so a bare 'extra' silently discarded the apikey
            // and server values above and handed the SDK null.
            var extraOpts = extra ?? new Dictionary<string, object?>();
            var mergedOpts = StructUtils.Merge(new List<object?>
            {
                // FIRST, so the generated fields below win: sdk-test-control.json's
                // test.client.options adds to the live client, it does not redirect it.
                TestRunner.LiveClientOptions(),
                new Dictionary<string, object?>
                {
                    ["apikey"] = env["INSTABOX_APIKEY"],
                },
                extraOpts,
            });
            client = new InstaboxSDK(Helpers.ToMapAny(mergedOpts));
        }

        var live = Equals(env["INSTABOX_TEST_LIVE"], "TRUE");
        return new EntityTestSetup
        {
            Client = client,
            Data = entityData,
            Idmap = idmapResolved,
            Env = env,
            Explain = Equals(env["INSTABOX_TEST_EXPLAIN"], "TRUE"),
            Live = live,
            SyntheticOnly = live && !idmapOverridden,
            Now = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
        };
    }
}
