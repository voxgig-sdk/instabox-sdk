// snapshot entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class SnapshotEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public SnapshotEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Snapshot();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = SnapshotBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "load", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "snapshot." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"snapshot.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/snapshots\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"snapshot.remove.3\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/snapshots/{id}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"snapshot.list.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        if (setup.Live)
        {
            foreach (var liveKey in new[] { "machine01" })
            {
                if (setup.SyntheticOnly || StructUtils.GetProp(setup.Idmap, liveKey) == null)
                {
                    TestRunner.LiveMiss(LIVE_STRICT, "Live entity test blocked: needs " + liveKey + " via INSTABOX_TEST_SNAPSHOT_ENTID");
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
        var snapshotRef01Ent = client.Snapshot();
        var snapshotRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "snapshot")),
            "snapshot_ref01"));
        snapshotRef01Data!["machine_id"] = setup.Idmap["machine01"];

        var snapshotRef01DataResult = snapshotRef01Ent.Create(snapshotRef01Data, null);
        snapshotRef01Data = Helpers.ToMapAny(snapshotRef01DataResult is IEntity snapshotRef01DataEntity ? snapshotRef01DataEntity.Data() : snapshotRef01DataResult);
        Assert.True(snapshotRef01Data != null, "expected create result to be a map");
        Assert.True(snapshotRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var snapshotRef01Match = new Dictionary<string, object?>();

        var snapshotRef01ListResult = snapshotRef01Ent.List(snapshotRef01Match, null);
        var snapshotRef01List = snapshotRef01ListResult as List<object?>;
        Assert.True(snapshotRef01List != null,
            $"expected list result to be a list, got {snapshotRef01ListResult?.GetType()}");

        var snapshotRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(snapshotRef01List!),
            new Dictionary<string, object?> { ["id"] = snapshotRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(snapshotRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var snapshotRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = snapshotRef01Data!["id"],
        };
        var snapshotRef01DataDt0Loaded = snapshotRef01Ent.Load(snapshotRef01MatchDt0, null);
        var snapshotRef01DataDt0LoadResult = Helpers.ToMapAny(snapshotRef01DataDt0Loaded is IEntity snapshotRef01DataDt0LoadedEntity ? snapshotRef01DataDt0LoadedEntity.Data() : snapshotRef01DataDt0Loaded);
        Assert.True(snapshotRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(snapshotRef01DataDt0LoadResult, "id"), StructUtils.GetProp(snapshotRef01Data, "id")), "expected load result id to match");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var snapshotRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = snapshotRef01Data!["id"],
        };
        snapshotRef01Ent.Remove(snapshotRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var snapshotRef01MatchRt0 = new Dictionary<string, object?>();

        var snapshotRef01ListRt0Result = snapshotRef01Ent.List(snapshotRef01MatchRt0, null);
        var snapshotRef01ListRt0 = snapshotRef01ListRt0Result as List<object?>;
        Assert.True(snapshotRef01ListRt0 != null,
            $"expected list result to be a list, got {snapshotRef01ListRt0Result?.GetType()}");

        var snapshotRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(snapshotRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = snapshotRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(snapshotRef01ListRt0NotFound),
            "expected removed entity to not be in list");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        var client = setup.Client;
        if (setup.Live)
        {
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "snapshot01");
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "snapshot",
                "id", liveId,
                () => client.Snapshot().List(new Dictionary<string, object?> { }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var snapshotRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.snapshot")));
        var snapshotRef01Data = snapshotRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(snapshotRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var snapshotRef01Ent = client.Snapshot();
        var snapshotRef01Match = new Dictionary<string, object?>();

        var snapshotRef01ListResult = snapshotRef01Ent.List(snapshotRef01Match, null);
        var snapshotRef01List = snapshotRef01ListResult as List<object?>;
        Assert.True(snapshotRef01List != null,
            $"expected list result to be a list, got {snapshotRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var snapshotRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = snapshotRef01Data!["id"],
        };
        var snapshotRef01DataDt0Loaded = snapshotRef01Ent.Load(snapshotRef01MatchDt0, null);
        var snapshotRef01DataDt0LoadResult = Helpers.ToMapAny(snapshotRef01DataDt0Loaded is IEntity snapshotRef01DataDt0LoadedEntity ? snapshotRef01DataDt0LoadedEntity.Data() : snapshotRef01DataDt0Loaded);
        Assert.True(snapshotRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(snapshotRef01DataDt0LoadResult, "id"), StructUtils.GetProp(snapshotRef01Data, "id")), "expected load result id to match");

    }

    [Fact]
    public async Task Stream()
    {
        var setup = SnapshotBasicSetup(!Fh.HasFeature("streaming") ? null : new Dictionary<string, object?>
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

        var ent = setup.Client.Snapshot();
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
        var setup2 = SnapshotBasicSetup(null);
        var ent2 = setup2.Client.Snapshot();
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
            throw new Exception("snapshot hook failed");

        public override void PreUnexpected(Context ctx) => Unexpected++;
    }

    [Fact]
    public async Task StreamError()
    {
        var offline = new Dictionary<string, object?> { ["net"] = new Dictionary<string, object?> { ["offline"] = true } };
        var err = await Assert.ThrowsAnyAsync<Exception>(async () =>
        {
            await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Snapshot().Stream("list", null, null)) { }
        });
        Assert.Contains("offline", err.Message);

        await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Snapshot().Stream("list", null,
            new Dictionary<string, object?> { ["ctrl"] = new Dictionary<string, object?> { ["throw"] = false } })) { }

        if (Fh.HasFeature("rbac"))
        {
            var denied = InstaboxSDK.TestSDK(null,
                new Dictionary<string, object?> { ["feature"] = new Dictionary<string, object?> { ["rbac"] = new Dictionary<string, object?> { ["active"] = true, ["deny"] = true } } });
            var denyerr = await Assert.ThrowsAnyAsync<InstaboxError>(async () =>
            {
                await foreach (var _ in denied.Snapshot().Stream("list", null, null)) { }
            });
            Assert.Equal("rbac_denied", denyerr.Code);
        }
    }

    [Fact]
    public async Task StreamCtrl()
    {
        var explain = new Dictionary<string, object?>();
        var ctrl = new Dictionary<string, object?> { ["explain"] = explain };
        await foreach (var _ in InstaboxSDK.TestSDK(null, null).Snapshot().Stream("list", null,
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

        var err = Assert.ThrowsAny<Exception>(() => client.Snapshot().List(null, null));
        Assert.Contains("hook failed", err.Message);
        Assert.True(hook.Unexpected > 0);

        var fired = hook.Unexpected;
        client.Snapshot().List(null, new Dictionary<string, object?> { ["throw"] = false });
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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Snapshot().List(
            new Dictionary<string, object?> { ["createdAt"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup SnapshotBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "snapshot",
            "SnapshotTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse snapshot test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "snapshot01", "snapshot02", "snapshot03", "machine01", "machine02", "machine03" },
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
            "INSTABOX_TEST_SNAPSHOT_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_SNAPSHOT_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_SNAPSHOT_ENTID"])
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
