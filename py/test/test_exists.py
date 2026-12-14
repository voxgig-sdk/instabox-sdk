# Instabox SDK exists test

import pytest
from instabox_sdk import InstaboxSDK


class TestExists:

    def test_should_create_test_sdk(self):
        testsdk = InstaboxSDK.test(None, None)
        assert testsdk is not None
