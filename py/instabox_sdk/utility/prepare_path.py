# Instabox SDK utility: prepare_path

from __future__ import annotations
from typing import TYPE_CHECKING, Any, cast
from instabox_sdk.utility.voxgig_struct import voxgig_struct as vs

if TYPE_CHECKING:
    from instabox_sdk.core.context import InstaboxContext


def prepare_path_util(ctx: InstaboxContext) -> str:
    point = ctx.point

    parts: list[Any] = []
    if point is not None:
        p = vs.getprop(point, "parts")
        if isinstance(p, list):
            parts = p

    return cast(str, vs.join(parts, "/", True))
