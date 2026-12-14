// activity_lease entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class ActivityLeaseEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public ActivityLeaseEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.ActivityLease();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = ActivityLeaseBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "update" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "activity_lease." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"activity_lease.update.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID}\"}");
            Console.WriteLine("skip: Live coverage incomplete: activity_lease.update.0 excluded (GET-only live run: needs PUT /v1/machines/{id}/activity-leases/{leaseID})");
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "machine01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_ACTIVITY_LEASE_ENTID");
                    return;
                }
            }
        }
        if (setup.Live)
        {
            TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a activity_lease record it did not create");
            return;
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var activityLeaseRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.activity_lease")));
        var activityLeaseRef01Data = activityLeaseRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(activityLeaseRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var activityLeaseRef01Ent = client.ActivityLease();
        var activityLeaseRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = activityLeaseRef01Data!["id"],
            ["machine_id"] = setup.Idmap["machine_id"],
        };

        var activityLeaseRef01MarkdefUp0Name = "expiresAt";
        var activityLeaseRef01MarkdefUp0Value = $"Mark01-activity_lease_ref01_{setup.Now}";
        activityLeaseRef01DataUp0Up[activityLeaseRef01MarkdefUp0Name] = activityLeaseRef01MarkdefUp0Value;

        var activityLeaseRef01ResdataUp0Result = activityLeaseRef01Ent.Update(activityLeaseRef01DataUp0Up, null);
        var activityLeaseRef01ResdataUp0 = Helpers.ToMapAny(activityLeaseRef01ResdataUp0Result is IEntity activityLeaseRef01ResdataUp0Entity ? activityLeaseRef01ResdataUp0Entity.Data() : activityLeaseRef01ResdataUp0Result);
        Assert.True(activityLeaseRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(activityLeaseRef01ResdataUp0, "id"), activityLeaseRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(activityLeaseRef01ResdataUp0![activityLeaseRef01MarkdefUp0Name], activityLeaseRef01MarkdefUp0Value),
            $"expected {activityLeaseRef01MarkdefUp0Name} to be updated, got {activityLeaseRef01ResdataUp0[activityLeaseRef01MarkdefUp0Name]}");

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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.ActivityLease().Update(
            new Dictionary<string, object?> { ["id"] = 1, ["machine_id"] = "x" }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup ActivityLeaseBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "activity_lease",
            "ActivityLeaseTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse activity_lease test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "activity_lease01", "activity_lease02", "activity_lease03", "machine01", "machine02", "machine03" },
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
            "INSTABOX_TEST_ACTIVITY_LEASE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_ACTIVITY_LEASE_ENTID"])
            ?? Helpers.ToMapAny(idmap)
            ?? new Dictionary<string, object?>();

        // Add machine_id alias for the update test.
        if (StructUtils.GetProp(idmapResolved, "machine_id") == null)
        {
            idmapResolved["machine_id"] = StructUtils.GetProp(idmapResolved, "machine01");
        }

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
