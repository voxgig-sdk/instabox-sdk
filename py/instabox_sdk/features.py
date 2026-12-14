# Instabox SDK feature factory

from instabox_sdk.feature.base_feature import InstaboxBaseFeature
from instabox_sdk.feature.debug_feature import InstaboxDebugFeature
from instabox_sdk.feature.idempotency_feature import InstaboxIdempotencyFeature
from instabox_sdk.feature.metrics_feature import InstaboxMetricsFeature
from instabox_sdk.feature.paging_feature import InstaboxPagingFeature
from instabox_sdk.feature.ratelimit_feature import InstaboxRatelimitFeature
from instabox_sdk.feature.retry_feature import InstaboxRetryFeature
from instabox_sdk.feature.secrets_feature import InstaboxSecretsFeature
from instabox_sdk.feature.test_feature import InstaboxTestFeature
from instabox_sdk.feature.timeout_feature import InstaboxTimeoutFeature


_FEATURES = {
    "base": lambda: InstaboxBaseFeature(),
    "debug": lambda: InstaboxDebugFeature(),
    "idempotency": lambda: InstaboxIdempotencyFeature(),
    "metrics": lambda: InstaboxMetricsFeature(),
    "paging": lambda: InstaboxPagingFeature(),
    "ratelimit": lambda: InstaboxRatelimitFeature(),
    "retry": lambda: InstaboxRetryFeature(),
    "secrets": lambda: InstaboxSecretsFeature(),
    "test": lambda: InstaboxTestFeature(),
    "timeout": lambda: InstaboxTimeoutFeature(),
}


def _make_feature(name):
    factory = _FEATURES.get(name)
    if factory is not None:
        return factory()
    return _FEATURES["base"]()


# True when this SDK was generated with the named feature class - the
# constructor's tolerance for extend-carried features reads this (an
# active name with no generated class must not become a BaseFeature
# stray when an extend instance carries it).
def _has_feature(name):
    return name in _FEATURES
