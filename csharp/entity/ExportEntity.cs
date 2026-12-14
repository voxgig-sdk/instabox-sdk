// Export entity client for the Instabox SDK.

using Voxgig.Struct;

namespace InstaboxSdk.Entity;

public class ExportEntity : InstaboxEntityBase
{
    public ExportEntity(InstaboxSDK client, Dictionary<string, object?>? entopts = null)
        : base(client, entopts, "export")
    {
    }

    public override IEntity Make()
    {
        return new ExportEntity(client, CloneOpts());
    }

    public static class BinarySlot
    {
        public const string Download = "download";
    }
    
    private static readonly IReadOnlyDictionary<string, InstaboxBinarySlot> BinarySlots =
        new Dictionary<string, InstaboxBinarySlot>
        {
            ["download"] = new InstaboxBinarySlot("download", "load", null),
        };
    
    // An entity's bytes never enter its data: they are reached by slot.
    public InstaboxBinaryHandle<ExportEntity> Binary(string slot)
    {
        return new InstaboxBinaryHandle<ExportEntity>(this, entctx, BinarySlots, slot);
    }


    public override object? Load(Dictionary<string, object?>? reqmatch,
        Dictionary<string, object?>? ctrl = null)
    {
        var ctx = utility.MakeContext(new Dictionary<string, object?>
        {
            ["opname"] = "load",
            ["ctrl"] = ctrl,
            ["match"] = match,
            ["data"] = data,
            ["reqmatch"] = reqmatch,
        }, entctx);
    
        return RunOp(ctx, () =>
        {
            if (ctx.Result != null)
            {
                if (ctx.Result.Resmatch != null)
                {
                    match = ctx.Result.Resmatch;
                }
                if (ctx.Result.Resdata != null)
                {
                    data = Helpers.ToMapAny(
                        Voxgig.Struct.StructUtils.Clone(ctx.Result.Resdata))
                        ?? new Dictionary<string, object?>();
                }
            }
        });
    }

    // (list not defined by this API - base class throws UnsupportedOp)

    public override object? Create(Dictionary<string, object?>? reqdata,
        Dictionary<string, object?>? ctrl = null)
    {
        var ctx = utility.MakeContext(new Dictionary<string, object?>
        {
            ["opname"] = "create",
            ["ctrl"] = ctrl,
            ["match"] = match,
            ["data"] = data,
            ["reqdata"] = reqdata,
        }, entctx);
    
        return RunOp(ctx, () =>
        {
            if (ctx.Result != null)
            {
                if (ctx.Result.Resdata != null)
                {
                    data = Helpers.ToMapAny(
                        Voxgig.Struct.StructUtils.Clone(ctx.Result.Resdata))
                        ?? new Dictionary<string, object?>();
                }
            }
        });
    }

    // (update not defined by this API - base class throws UnsupportedOp)

    // (patch not defined by this API - base class throws UnsupportedOp)

    // (remove not defined by this API - base class throws UnsupportedOp)
}
