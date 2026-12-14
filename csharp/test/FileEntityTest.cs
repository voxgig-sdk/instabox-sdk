// file entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class FileEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public FileEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.File();
        Assert.NotNull(ent);
    }

    // The FileFileFlow: each step moves content by the model's rule; a read
    // compares with what was written and with the model's own digest of it.
    [Fact]
    public void FileFlow()
    {
        var setup = FileBasicSetup(null);
        var _fmode = setup.Live ? "live" : "unit";
        foreach (var _op in new string[] {  })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped("entityOp", "file." + _op, _fmode);
            if (_shouldSkip)
            {
                return;
            }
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
        global::InstaboxSdk.Entity.FileEntity At(Dictionary<string, object?> match)
        {
            var ent = (global::InstaboxSdk.Entity.FileEntity)client.File();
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
                ["file"] = new Dictionary<string, object?>
                {
                    [match.GetValueOrDefault("id") is { } id ? Convert.ToString(id) ?? "" :
                        StructUtils.KeysOf(StructUtils.GetPath(setup.Data, "existing.file"))
                            .FirstOrDefault() ?? ""] = new Dictionary<string, object?>
                    {
                        ["" == slot ? "$body" : slot] = TestRunner.FileContent("bytes", 64, 0),
                    },
                },
            });


        var fileLine = "file: FileFileFlow moved " + moved + " transfer(s), " + offline + " left to a live run";
        Console.WriteLine(fileLine);
        _out.WriteLine(fileLine);
    }

    [Fact]
    public void Basic()
    {
        var setup = FileBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "list" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "file." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live)
        {
            foreach (var liveKey in new[] { "snapshot01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_FILE_ENTID");
                    return;
                }
            }
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var fileRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.file")));
        var fileRef01Data = fileRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(fileRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var fileRef01Ent = client.File();
        var fileRef01Match = new Dictionary<string, object?>
        {
            ["snapshot_id"] = setup.Idmap["snapshot01"],
        };

        var fileRef01ListResult = fileRef01Ent.List(fileRef01Match, null);
        var fileRef01List = fileRef01ListResult as List<object?>;
        Assert.True(fileRef01List != null,
            $"expected list result to be a list, got {fileRef01ListResult?.GetType()}");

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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.File().List(
            new Dictionary<string, object?> { ["machine_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup FileBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "file",
            "FileTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse file test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "file01", "file02", "file03", "machine01", "machine02", "machine03", "snapshot01", "snapshot02", "snapshot03" },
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
            "INSTABOX_TEST_FILE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_FILE_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_FILE_ENTID"])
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
