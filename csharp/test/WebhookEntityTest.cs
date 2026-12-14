// webhook entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class WebhookEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public WebhookEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Webhook();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = WebhookBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "update", "load", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "webhook." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"webhook.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/orgs/{id}/webhooks/{webhookId}/rotate\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"webhook.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/orgs/{id}/webhooks/{webhookId}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"webhook.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/orgs/{id}/webhooks/{webhookId}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"webhook.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "org01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_WEBHOOK_ENTID");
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
        var webhookRef01Ent = client.Webhook();
        var webhookRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "webhook")),
            "webhook_ref01"));
        webhookRef01Data!["org_id"] = setup.Idmap["org01"];

        var webhookRef01DataResult = webhookRef01Ent.Create(webhookRef01Data, null);
        webhookRef01Data = Helpers.ToMapAny(webhookRef01DataResult is IEntity webhookRef01DataEntity ? webhookRef01DataEntity.Data() : webhookRef01DataResult);
        Assert.True(webhookRef01Data != null, "expected create result to be a map");
        Assert.True(webhookRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var webhookRef01Match = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var webhookRef01ListResult = webhookRef01Ent.List(webhookRef01Match, null);
        var webhookRef01List = webhookRef01ListResult as List<object?>;
        Assert.True(webhookRef01List != null,
            $"expected list result to be a list, got {webhookRef01ListResult?.GetType()}");

        var webhookRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(webhookRef01List!),
            new Dictionary<string, object?> { ["id"] = webhookRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(webhookRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var webhookRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = webhookRef01Data!["id"],
            ["org_id"] = setup.Idmap["org_id"],
        };

        var webhookRef01MarkdefUp0Name = "createdAt";
        var webhookRef01MarkdefUp0Value = $"Mark01-webhook_ref01_{setup.Now}";
        webhookRef01DataUp0Up[webhookRef01MarkdefUp0Name] = webhookRef01MarkdefUp0Value;

        var webhookRef01ResdataUp0Result = webhookRef01Ent.Update(webhookRef01DataUp0Up, null);
        var webhookRef01ResdataUp0 = Helpers.ToMapAny(webhookRef01ResdataUp0Result is IEntity webhookRef01ResdataUp0Entity ? webhookRef01ResdataUp0Entity.Data() : webhookRef01ResdataUp0Result);
        Assert.True(webhookRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(webhookRef01ResdataUp0, "id"), webhookRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(webhookRef01ResdataUp0![webhookRef01MarkdefUp0Name], webhookRef01MarkdefUp0Value),
            $"expected {webhookRef01MarkdefUp0Name} to be updated, got {webhookRef01ResdataUp0[webhookRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var webhookRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = webhookRef01Data!["id"],
        };
        webhookRef01MatchDt0["org_id"] = StructUtils.GetProp(setup.Idmap, "org_id") ?? StructUtils.GetProp(setup.Idmap, "org01");
        var webhookRef01DataDt0Loaded = webhookRef01Ent.Load(webhookRef01MatchDt0, null);
        var webhookRef01DataDt0LoadResult = Helpers.ToMapAny(webhookRef01DataDt0Loaded is IEntity webhookRef01DataDt0LoadedEntity ? webhookRef01DataDt0LoadedEntity.Data() : webhookRef01DataDt0Loaded);
        Assert.True(webhookRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(webhookRef01DataDt0LoadResult, "id"), StructUtils.GetProp(webhookRef01Data, "id")), "expected load result id to match");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var webhookRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = webhookRef01Data!["id"],
        };
        webhookRef01MatchRm0["org_id"] = StructUtils.GetProp(setup.Idmap, "org_id") ?? StructUtils.GetProp(setup.Idmap, "org01");
        webhookRef01Ent.Remove(webhookRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var webhookRef01MatchRt0 = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var webhookRef01ListRt0Result = webhookRef01Ent.List(webhookRef01MatchRt0, null);
        var webhookRef01ListRt0 = webhookRef01ListRt0Result as List<object?>;
        Assert.True(webhookRef01ListRt0 != null,
            $"expected list result to be a list, got {webhookRef01ListRt0Result?.GetType()}");

        var webhookRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(webhookRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = webhookRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(webhookRef01ListRt0NotFound),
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
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_WEBHOOK_ENTID");
                    return;
                }
            }
        }
        var client = setup.Client;
        if (setup.Live)
        {
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "webhook01");
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "webhook",
                "id", liveId,
                () => client.Webhook().List(new Dictionary<string, object?> { ["org_id"] = setup.Idmap["org01"], }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var webhookRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.webhook")));
        var webhookRef01Data = webhookRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(webhookRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var webhookRef01Ent = client.Webhook();
        var webhookRef01Match = new Dictionary<string, object?>
        {
            ["org_id"] = setup.Idmap["org01"],
        };

        var webhookRef01ListResult = webhookRef01Ent.List(webhookRef01Match, null);
        var webhookRef01List = webhookRef01ListResult as List<object?>;
        Assert.True(webhookRef01List != null,
            $"expected list result to be a list, got {webhookRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var webhookRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = webhookRef01Data!["id"],
        };
        webhookRef01MatchDt0["org_id"] = StructUtils.GetProp(setup.Idmap, "org_id") ?? StructUtils.GetProp(setup.Idmap, "org01");
        var webhookRef01DataDt0Loaded = webhookRef01Ent.Load(webhookRef01MatchDt0, null);
        var webhookRef01DataDt0LoadResult = Helpers.ToMapAny(webhookRef01DataDt0Loaded is IEntity webhookRef01DataDt0LoadedEntity ? webhookRef01DataDt0LoadedEntity.Data() : webhookRef01DataDt0Loaded);
        Assert.True(webhookRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(webhookRef01DataDt0LoadResult, "id"), StructUtils.GetProp(webhookRef01Data, "id")), "expected load result id to match");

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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Webhook().List(
            new Dictionary<string, object?> { ["org_id"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup WebhookBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "webhook",
            "WebhookTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse webhook test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "webhook01", "webhook02", "webhook03", "org01", "org02", "org03" },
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
            "INSTABOX_TEST_WEBHOOK_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_WEBHOOK_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_WEBHOOK_ENTID"])
            ?? Helpers.ToMapAny(idmap)
            ?? new Dictionary<string, object?>();

        // Add org_id alias for the update test.
        if (StructUtils.GetProp(idmapResolved, "org_id") == null)
        {
            idmapResolved["org_id"] = StructUtils.GetProp(idmapResolved, "org01");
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
