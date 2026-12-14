// machine_secret entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class MachineSecretEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public MachineSecretEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.MachineSecret();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = MachineSecretBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "update", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "machine_secret." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"machine_secret.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/secrets\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"machine_secret.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/machines/{id}/secrets\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "machine01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_MACHINE_SECRET_ENTID");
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
        var machineSecretRef01Ent = client.MachineSecret();
        var machineSecretRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "machine_secret")),
            "machine_secret_ref01"));
        machineSecretRef01Data!["machine_id"] = setup.Idmap["machine01"];

        var machineSecretRef01DataResult = machineSecretRef01Ent.Create(machineSecretRef01Data, null);
        machineSecretRef01Data = Helpers.ToMapAny(machineSecretRef01DataResult is IEntity machineSecretRef01DataEntity ? machineSecretRef01DataEntity.Data() : machineSecretRef01DataResult);
        Assert.True(machineSecretRef01Data != null, "expected create result to be a map");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var machineSecretRef01DataUp0Up = new Dictionary<string, object?>
        {
        };

        var machineSecretRef01ResdataUp0Result = machineSecretRef01Ent.Update(machineSecretRef01DataUp0Up, null);
        var machineSecretRef01ResdataUp0 = Helpers.ToMapAny(machineSecretRef01ResdataUp0Result is IEntity machineSecretRef01ResdataUp0Entity ? machineSecretRef01ResdataUp0Entity.Data() : machineSecretRef01ResdataUp0Result);
        Assert.True(machineSecretRef01ResdataUp0 != null, "expected update result to be a map");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var machineSecretRef01MatchDt0 = new Dictionary<string, object?>();
        var machineSecretRef01DataDt0Loaded = machineSecretRef01Ent.Load(machineSecretRef01MatchDt0, null);
        Assert.True(machineSecretRef01DataDt0Loaded != null, "expected load result to be non-null");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var machineSecretRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.machine_secret")));
        var machineSecretRef01Data = machineSecretRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(machineSecretRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var machineSecretRef01Ent = client.MachineSecret();
        var machineSecretRef01MatchDt0 = new Dictionary<string, object?>();
        var machineSecretRef01DataDt0Loaded = machineSecretRef01Ent.Load(machineSecretRef01MatchDt0, null);
        Assert.True(machineSecretRef01DataDt0Loaded != null, "expected load result to be non-null");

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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.MachineSecret().Load(
            new Dictionary<string, object?> { ["machine_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup MachineSecretBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "machine_secret",
            "MachineSecretTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse machine_secret test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "machine_secret01", "machine_secret02", "machine_secret03", "machine01", "machine02", "machine03" },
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
            "INSTABOX_TEST_MACHINE_SECRET_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_MACHINE_SECRET_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_MACHINE_SECRET_ENTID"])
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
