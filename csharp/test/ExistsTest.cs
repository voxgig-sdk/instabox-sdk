// Instabox SDK exists test.

using Xunit;

using InstaboxSdk;

namespace InstaboxSdk.Test;

public class ExistsTest
{
    [Fact]
    public void TestMode()
    {
        var testsdk = InstaboxSDK.TestSDK(null, null);
        Assert.NotNull(testsdk);
    }
}
