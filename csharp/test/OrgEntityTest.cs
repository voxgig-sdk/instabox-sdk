// org entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class OrgEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public OrgEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Org();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = OrgBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "list", "update", "load" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "org." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"org.update.1\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/orgs/{id}\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: " + "the flow updates a org record it did not create");
            return;
        }
        var client = setup.Client;

        // Bootstrap entity data from existing test data (no create step in flow).
        var orgRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.org")));
        var orgRef01Data = orgRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(orgRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var orgRef01Ent = client.Org();
        var orgRef01Match = new Dictionary<string, object?>();

        var orgRef01ListResult = orgRef01Ent.List(orgRef01Match, null);
        var orgRef01List = orgRef01ListResult as List<object?>;
        Assert.True(orgRef01List != null,
            $"expected list result to be a list, got {orgRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var orgRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = orgRef01Data!["id"],
        };

        var orgRef01MarkdefUp0Name = "cardMissingAt";
        var orgRef01MarkdefUp0Value = $"Mark01-org_ref01_{setup.Now}";
        orgRef01DataUp0Up[orgRef01MarkdefUp0Name] = orgRef01MarkdefUp0Value;

        var orgRef01ResdataUp0Result = orgRef01Ent.Update(orgRef01DataUp0Up, null);
        var orgRef01ResdataUp0 = Helpers.ToMapAny(orgRef01ResdataUp0Result is IEntity orgRef01ResdataUp0Entity ? orgRef01ResdataUp0Entity.Data() : orgRef01ResdataUp0Result);
        Assert.True(orgRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(orgRef01ResdataUp0, "id"), orgRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(orgRef01ResdataUp0![orgRef01MarkdefUp0Name], orgRef01MarkdefUp0Value),
            $"expected {orgRef01MarkdefUp0Name} to be updated, got {orgRef01ResdataUp0[orgRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var orgRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = orgRef01Data!["id"],
        };
        var orgRef01DataDt0Loaded = orgRef01Ent.Load(orgRef01MatchDt0, null);
        var orgRef01DataDt0LoadResult = Helpers.ToMapAny(orgRef01DataDt0Loaded is IEntity orgRef01DataDt0LoadedEntity ? orgRef01DataDt0LoadedEntity.Data() : orgRef01DataDt0Loaded);
        Assert.True(orgRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(orgRef01DataDt0LoadResult, "id"), StructUtils.GetProp(orgRef01Data, "id")), "expected load result id to match");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        var client = setup.Client;
        if (setup.Live)
        {
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "org01");
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "org",
                "id", liveId,
                () => client.Org().List(new Dictionary<string, object?> { }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var orgRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.org")));
        var orgRef01Data = orgRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(orgRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var orgRef01Ent = client.Org();
        var orgRef01Match = new Dictionary<string, object?>();

        var orgRef01ListResult = orgRef01Ent.List(orgRef01Match, null);
        var orgRef01List = orgRef01ListResult as List<object?>;
        Assert.True(orgRef01List != null,
            $"expected list result to be a list, got {orgRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var orgRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = orgRef01Data!["id"],
        };
        var orgRef01DataDt0Loaded = orgRef01Ent.Load(orgRef01MatchDt0, null);
        var orgRef01DataDt0LoadResult = Helpers.ToMapAny(orgRef01DataDt0Loaded is IEntity orgRef01DataDt0LoadedEntity ? orgRef01DataDt0LoadedEntity.Data() : orgRef01DataDt0Loaded);
        Assert.True(orgRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(orgRef01DataDt0LoadResult, "id"), StructUtils.GetProp(orgRef01Data, "id")), "expected load result id to match");

    }

    [Fact]
    public async Task Stream()
    {
        var setup = OrgBasicSetup(!Fh.HasFeature("streaming") ? null : new Dictionary<string, object?>
        {
            ["feature"] = new Dictionary<string, object?>
            {
                ["streaming"] = new Dictionary<string, object?> { ["active"] = true },
            },
        });
        if (setup.Live)
        {
            return; // unit mode only - streams the seeded fixture data
        }

        var ent = setup.Client.Org();
        var match = new Dictionary<string, object?>();

        // Materialised list result for the same op.
        var listed = ent.List(match, null) as List<object?> ?? new List<object?>();

        // stream("list") yields items via the streaming feature's iterator.
        var streamed = new List<object?>();
        await foreach (var item in ent.Stream("list", match, null))
        {
            streamed.Add(item);
        }
        Assert.True(streamed.Count > 0, "expected stream to yield items");
        Assert.Equal(listed.Count, streamed.Count);

        // Fallback: with streaming inactive, stream still yields the
        // materialised items.
        var setup2 = OrgBasicSetup(null);
        var ent2 = setup2.Client.Org();
        var streamed2 = new List<object?>();
        await foreach (var item in ent2.Stream("list", match, null))
        {
            streamed2.Add(item);
        }
        Assert.Equal(listed.Count, streamed2.Count);
    }

    private sealed class FailHook : BaseFeature
    {
        public int Unexpected;

        public FailHook()
        {
            Name = "failhook";
            Version = "0.0.1";
            Active = true;
        }

        public override void PreSpec(Context ctx) =>
            throw new Exception("org hook failed");

        public override void PreUnexpected(Context ctx) => Unexpected++;
    }

    [Fact]
    public async Task StreamError()
    {
        var offline = new Dictionary<string, object?> { ["net"] = new Dictionary<string, object?> { ["offline"] = true } };
        var err = await Assert.ThrowsAnyAsync<Exception>(async () =>
        {
            await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Org().Stream("list", null, null)) { }
        });
        Assert.Contains("offline", err.Message);

        await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Org().Stream("list", null,
            new Dictionary<string, object?> { ["ctrl"] = new Dictionary<string, object?> { ["throw"] = false } })) { }

        if (Fh.HasFeature("rbac"))
        {
            var denied = InstaboxSDK.TestSDK(null,
                new Dictionary<string, object?> { ["feature"] = new Dictionary<string, object?> { ["rbac"] = new Dictionary<string, object?> { ["active"] = true, ["deny"] = true } } });
            var denyerr = await Assert.ThrowsAnyAsync<InstaboxError>(async () =>
            {
                await foreach (var _ in denied.Org().Stream("list", null, null)) { }
            });
            Assert.Equal("rbac_denied", denyerr.Code);
        }
    }

    [Fact]
    public async Task StreamCtrl()
    {
        var explain = new Dictionary<string, object?>();
        var ctrl = new Dictionary<string, object?> { ["explain"] = explain };
        await foreach (var _ in InstaboxSDK.TestSDK(null, null).Org().Stream("list", null,
            new Dictionary<string, object?> { ["ctrl"] = ctrl })) { }
        Assert.Equal(new[] { "explain" }, ctrl.Keys.ToArray());
        Assert.Same(explain, ctrl["explain"]);
        Assert.NotEmpty(explain);
    }

    [Fact]
    public void Unexpected()
    {
        var hook = new FailHook();
        var client = new InstaboxSDK(new Dictionary<string, object?>
        {
            ["feature"] = new Dictionary<string, object?> { ["test"] = new Dictionary<string, object?> { ["active"] = true } },
            ["extend"] = new List<object?> { hook },
        });

        var err = Assert.ThrowsAny<Exception>(() => client.Org().List(null, null));
        Assert.Contains("hook failed", err.Message);
        Assert.True(hook.Unexpected > 0);

        var fired = hook.Unexpected;
        client.Org().List(null, new Dictionary<string, object?> { ["throw"] = false });
        Assert.True(hook.Unexpected > fired);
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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Org().List(
            new Dictionary<string, object?> { ["cardMissingAt"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup OrgBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "org",
            "OrgTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse org test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "org01", "org02", "org03" },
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
            "INSTABOX_TEST_ORG_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_ORG_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_ORG_ENTID"])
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
