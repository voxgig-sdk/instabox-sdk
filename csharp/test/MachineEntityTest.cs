// machine entity test - basic flow (generated from the API model).

using System.Text;
using System.Text.Json;

using InstaboxSdk.Feature;
using Voxgig.Struct;
using Xunit;
using Xunit.Abstractions;

namespace InstaboxSdk.Test;

public class MachineEntityTest
{
    // main.kit.test.live.strict is true (the default is true): a live
    // request that fails, or a live test missing an input it needs,
    // fails the test.
    // An account with no record for a test to read skips it either way.
    private const bool LIVE_STRICT = true;

    private readonly ITestOutputHelper _out;

    public MachineEntityTest(ITestOutputHelper output)
    {
        _out = output;
    }

    [Fact]
    public void Instance()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        var ent = testsdk.Machine();
        Assert.NotNull(ent);
    }

    [Fact]
    public void Basic()
    {
        var setup = MachineBasicSetup(null);
        // Per-op sdk-test-control.json skip - basic test exercises a flow
        // with multiple ops; skipping any op skips the whole flow.
        var _mode = setup.Live ? "live" : "unit";
        foreach (var _op in new[] { "create", "list", "update", "load", "remove" })
        {
            var (_shouldSkip, _) = TestRunner.IsControlSkipped(
                "entityOp", "machine." + _op, _mode);
            if (_shouldSkip)
            {
                return; // skipped via sdk-test-control.json
            }
        }
        if (setup.Live && Environment.GetEnvironmentVariable("VOXGIG_GETONLY_GUARD") == "TRUE")
        {
            Console.WriteLine("LIVE STEP {\"id\":\"machine.create.0\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs POST /v1/machines/{id}/connections\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"machine.update.2\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs PATCH /v1/machines/{id}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"machine.remove.4\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: needs DELETE /v1/machines/{id}\"}");
            Console.WriteLine("LIVE STEP {\"id\":\"machine.list.5\",\"state\":\"excluded\",\"attempted\":false,\"reason\":\"GET-only live run: checks a removal this run does not make\"}");
            BasicGetOnly(setup);
            return;
        }

        var client = setup.Client;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // CREATE
        var machineRef01Ent = client.Machine();
        var machineRef01Data = Helpers.ToMapAny(StructUtils.GetProp(
            StructUtils.GetPath(setup.Data, StructUtils.Jt("new", "machine")),
            "machine_ref01"));

        var machineRef01DataResult = machineRef01Ent.Create(machineRef01Data, null);
        machineRef01Data = Helpers.ToMapAny(machineRef01DataResult is IEntity machineRef01DataEntity ? machineRef01DataEntity.Data() : machineRef01DataResult);
        Assert.True(machineRef01Data != null, "expected create result to be a map");
        Assert.True(machineRef01Data!["id"] != null, "expected created entity to have an id");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var machineRef01Match = new Dictionary<string, object?>();

        var machineRef01ListResult = machineRef01Ent.List(machineRef01Match, null);
        var machineRef01List = machineRef01ListResult as List<object?>;
        Assert.True(machineRef01List != null,
            $"expected list result to be a list, got {machineRef01ListResult?.GetType()}");

        var machineRef01ListFound = StructUtils.Select(
            TestRunner.EntityListToData(machineRef01List!),
            new Dictionary<string, object?> { ["id"] = machineRef01Data!["id"] });
        Assert.False(StructUtils.IsEmpty(machineRef01ListFound),
            "expected to find created entity in list");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // UPDATE
        var machineRef01DataUp0Up = new Dictionary<string, object?>
        {
            ["id"] = machineRef01Data!["id"],
        };

        var machineRef01MarkdefUp0Name = "appTemplateId";
        var machineRef01MarkdefUp0Value = $"Mark01-machine_ref01_{setup.Now}";
        machineRef01DataUp0Up[machineRef01MarkdefUp0Name] = machineRef01MarkdefUp0Value;

        var machineRef01ResdataUp0Result = machineRef01Ent.Update(machineRef01DataUp0Up, null);
        var machineRef01ResdataUp0 = Helpers.ToMapAny(machineRef01ResdataUp0Result is IEntity machineRef01ResdataUp0Entity ? machineRef01ResdataUp0Entity.Data() : machineRef01ResdataUp0Result);
        Assert.True(machineRef01ResdataUp0 != null, "expected update result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(machineRef01ResdataUp0, "id"), machineRef01DataUp0Up["id"]), "expected update result id to match");
        Assert.True(Equals(machineRef01ResdataUp0![machineRef01MarkdefUp0Name], machineRef01MarkdefUp0Value),
            $"expected {machineRef01MarkdefUp0Name} to be updated, got {machineRef01ResdataUp0[machineRef01MarkdefUp0Name]}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var machineRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = machineRef01Data!["id"],
        };
        var machineRef01DataDt0Loaded = machineRef01Ent.Load(machineRef01MatchDt0, null);
        var machineRef01DataDt0LoadResult = Helpers.ToMapAny(machineRef01DataDt0Loaded is IEntity machineRef01DataDt0LoadedEntity ? machineRef01DataDt0LoadedEntity.Data() : machineRef01DataDt0Loaded);
        Assert.True(machineRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(machineRef01DataDt0LoadResult, "id"), StructUtils.GetProp(machineRef01Data, "id")), "expected load result id to match");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // REMOVE
        var machineRef01MatchRm0 = new Dictionary<string, object?>
        {
            ["id"] = machineRef01Data!["id"],
        };
        machineRef01Ent.Remove(machineRef01MatchRm0, null);

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var machineRef01MatchRt0 = new Dictionary<string, object?>();

        var machineRef01ListRt0Result = machineRef01Ent.List(machineRef01MatchRt0, null);
        var machineRef01ListRt0 = machineRef01ListRt0Result as List<object?>;
        Assert.True(machineRef01ListRt0 != null,
            $"expected list result to be a list, got {machineRef01ListRt0Result?.GetType()}");

        var machineRef01ListRt0NotFound = StructUtils.Select(
            TestRunner.EntityListToData(machineRef01ListRt0!),
            new Dictionary<string, object?> { ["id"] = machineRef01Data!["id"] });
        Assert.True(StructUtils.IsEmpty(machineRef01ListRt0NotFound),
            "expected removed entity to not be in list");

    }

    private static void BasicGetOnly(EntityTestSetup setup)
    {
        var client = setup.Client;
        if (setup.Live)
        {
            var liveId = setup.SyntheticOnly ? null : StructUtils.GetProp(setup.Idmap, "machine01");
            TestRunner.LivePace();
            if (!TestRunner.LiveExisting(setup.Data, LIVE_STRICT, "machine",
                "id", liveId,
                () => client.Machine().List(new Dictionary<string, object?> { }, null)))
            {
                return;
            }
        }

        // Bootstrap entity data from existing test data (no create step in flow).
        var machineRef01DataRaw = StructUtils.Items(
            Helpers.ToMapAny(StructUtils.GetPath(setup.Data, "existing.machine")));
        var machineRef01Data = machineRef01DataRaw.Count > 0
            ? Helpers.ToMapAny(machineRef01DataRaw[0][1])
            : null;

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LIST
        var machineRef01Ent = client.Machine();
        var machineRef01Match = new Dictionary<string, object?>();

        var machineRef01ListResult = machineRef01Ent.List(machineRef01Match, null);
        var machineRef01List = machineRef01ListResult as List<object?>;
        Assert.True(machineRef01List != null,
            $"expected list result to be a list, got {machineRef01ListResult?.GetType()}");

        if (setup.Live)
        {
            TestRunner.LivePace();
        }
        // LOAD
        var machineRef01MatchDt0 = new Dictionary<string, object?>
        {
            ["id"] = machineRef01Data!["id"],
        };
        var machineRef01DataDt0Loaded = machineRef01Ent.Load(machineRef01MatchDt0, null);
        var machineRef01DataDt0LoadResult = Helpers.ToMapAny(machineRef01DataDt0Loaded is IEntity machineRef01DataDt0LoadedEntity ? machineRef01DataDt0LoadedEntity.Data() : machineRef01DataDt0Loaded);
        Assert.True(machineRef01DataDt0LoadResult != null, "expected load result to be a map");
        Assert.True(TestRunner.LiveSameId(StructUtils.GetProp(machineRef01DataDt0LoadResult, "id"), StructUtils.GetProp(machineRef01Data, "id")), "expected load result id to match");

    }

    [Fact]
    public async Task Stream()
    {
        var setup = MachineBasicSetup(!Fh.HasFeature("streaming") ? null : new Dictionary<string, object?>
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

        var ent = setup.Client.Machine();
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
        var setup2 = MachineBasicSetup(null);
        var ent2 = setup2.Client.Machine();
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
            throw new Exception("machine hook failed");

        public override void PreUnexpected(Context ctx) => Unexpected++;
    }

    [Fact]
    public async Task StreamError()
    {
        var offline = new Dictionary<string, object?> { ["net"] = new Dictionary<string, object?> { ["offline"] = true } };
        var err = await Assert.ThrowsAnyAsync<Exception>(async () =>
        {
            await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Machine().Stream("list", null, null)) { }
        });
        Assert.Contains("offline", err.Message);

        await foreach (var _ in InstaboxSDK.TestSDK(offline, null).Machine().Stream("list", null,
            new Dictionary<string, object?> { ["ctrl"] = new Dictionary<string, object?> { ["throw"] = false } })) { }

        if (Fh.HasFeature("rbac"))
        {
            var denied = InstaboxSDK.TestSDK(null,
                new Dictionary<string, object?> { ["feature"] = new Dictionary<string, object?> { ["rbac"] = new Dictionary<string, object?> { ["active"] = true, ["deny"] = true } } });
            var denyerr = await Assert.ThrowsAnyAsync<InstaboxError>(async () =>
            {
                await foreach (var _ in denied.Machine().Stream("list", null, null)) { }
            });
            Assert.Equal("rbac_denied", denyerr.Code);
        }
    }

    [Fact]
    public async Task StreamCtrl()
    {
        var explain = new Dictionary<string, object?>();
        var ctrl = new Dictionary<string, object?> { ["explain"] = explain };
        await foreach (var _ in InstaboxSDK.TestSDK(null, null).Machine().Stream("list", null,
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

        var err = Assert.ThrowsAny<Exception>(() => client.Machine().List(null, null));
        Assert.Contains("hook failed", err.Message);
        Assert.True(hook.Unexpected > 0);

        var fired = hook.Unexpected;
        client.Machine().List(null, new Dictionary<string, object?> { ["throw"] = false });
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
        var err = Assert.ThrowsAny<InstaboxError>(() => client.Machine().List(
            new Dictionary<string, object?> { ["cursor"] = 1 }, null));
        Assert.Equal("validate_failed", err.Code);
    }

    private static EntityTestSetup MachineBasicSetup(
        Dictionary<string, object?>? extra)
    {
        TestRunner.LoadEnvLocal();

        var entityDataFile = Path.Combine(TestRunner.TestDir(),
            "..", "..", ".sdk", "test", "entity", "machine",
            "MachineTestData.json");

        var entityDataEl = JsonSerializer.Deserialize<JsonElement>(
            File.ReadAllText(entityDataFile));
        var entityData = StructRunner.ConvertElement(entityDataEl)
            as Dictionary<string, object?>
            ?? throw new InvalidOperationException(
                "failed to parse machine test data");

        var options = new Dictionary<string, object?>
        {
            ["entity"] = entityData["existing"],
        };

        var client = InstaboxSDK.TestSDK(options, extra);

        // Generate idmap via transform, matching the TS pattern.
        var idmap = StructUtils.Transform(
            new List<object?> { "machine01", "machine02", "machine03" },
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
            "INSTABOX_TEST_MACHINE_ENTID") ?? "";
        var idmapOverridden = entidEnvRaw != "" &&
            entidEnvRaw.Trim().StartsWith("{");

        var env = TestRunner.EnvOverride(new Dictionary<string, object?>
        {
            ["INSTABOX_TEST_MACHINE_ENTID"] = idmap,
            ["INSTABOX_TEST_LIVE"] = "FALSE",
            ["INSTABOX_TEST_EXPLAIN"] = "FALSE",
            ["INSTABOX_APIKEY"] = "",
        });

        var idmapResolved = Helpers.ToMapAny(env["INSTABOX_TEST_MACHINE_ENTID"])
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
