// invite entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class InviteEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public InviteEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Invite();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = InviteBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "invite." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"invite.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/invites/{inviteId}/resend\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"invite.remove.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/orgs/{id}/invites/{inviteId}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"invite.list.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "org01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_INVITE_ENTID");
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
        var inviteRef01Ent = client.Invite();
        var inviteRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "invite")),
            "invite_ref01"));
        inviteRef01Data!["org_id"] = setup.Idmap["org01"];

        var inviteRef01DataResult = inviteRef01Ent.Create(inviteRef01Data, null);
        inviteRef01Data = Helpers.ToMapAny(inviteRef01DataResult is IEntity inviteRef01DataEntity ? inviteRef01DataEntity.Data() : inviteRef01DataResult);
        Assert.True(inviteRef01Data != null, "expected create result to be a map");
        Assert.True(inviteRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var inviteRef01Match = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var inviteRef01ListResult = inviteRef01Ent.List(inviteRef01Match, null);
        var inviteRef01List = inviteRef01ListResult as List<object?>;
        Assert.True(inviteRef01List != null,
            $"expected list result to be a list, got {inviteRef01ListResult?.GetType()}");

        var inviteRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(inviteRef01List!),
            new Dictionary<string, object?> { ["id"] = inviteRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(inviteRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var inviteRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = inviteRef01Data!["id"],
        };
        inviteRef01MatchRm0["org_id"] = StructUtils.GetProp(setup.Idmap, "org_id") ?? StructUtils.GetProp(setup.Idmap, "org01");
        inviteRef01Ent.Remove(inviteRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var inviteRef01MatchRt0 = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var inviteRef01ListRt0Result = inviteRef01Ent.List(inviteRef01MatchRt0, null);
        var inviteRef01ListRt0 = inviteRef01ListRt0Result as List<object?>;
        Assert.True(inviteRef01ListRt0 != null,
            $"expected list result to be a list, got {inviteRef01ListRt0Result?.GetType()}");

        var inviteRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(inviteRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = inviteRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(inviteRef01ListRt0NotFound),
            "expected removed entity to not be in list");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        if (setup.Live)
        {
            foreach (var liveKey in new[] { "org01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_INVITE_ENTID");
                    return;
                }
            }
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var inviteRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.invite")));
        var inviteRef01Data = inviteRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(inviteRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var inviteRef01Ent = client.Invite();
        var inviteRef01Match = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var inviteRef01ListResult = inviteRef01Ent.List(inviteRef01Match, null);
        var inviteRef01List = inviteRef01ListResult as List<object?>;
        Assert.True(inviteRef01List != null,
            $"expected list result to be a list, got {inviteRef01ListResult?.GetType()}");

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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Invite().List(
            new Dictionary<string, object?> { ["org_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup InviteBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "invite",
            "InviteTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse invite test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "invite01", "invite02", "invite03", "org01", "org02", "org03" },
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
            "INSTABOX_TEST_INVITE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_INVITE_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_INVITE_ENTID"])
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
