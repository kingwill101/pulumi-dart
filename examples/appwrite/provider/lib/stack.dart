import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;
import 'package:pulumi_appwrite/providers.dart' as appwrite_providers;

/// Ported from the Terraform example `examples/provider/provider.tf` in
/// `appwrite/terraform-provider-appwrite`: configure the provider explicitly
/// and bind a resource to that provider instance.
class AppwriteProviderStack extends pulumi.Stack {
  AppwriteProviderStack() {
    final config = pulumi.Config('appwrite');

    final provider = appwrite_providers.ProviderProvider(
      'appwrite',
      args: appwrite_providers.ProviderArgs(
        endpoint: config.require('endpoint').output(),
        projectId: config.require('projectId').output(),
        organizationId: config.require('organizationId').output(),
        apiKey: config.require('apiKey').output(),
        organizationApiKey: config.require('organizationApiKey').output(),
      ),
    );

    final bucket = appwrite.StorageBucket(
      'exampleBucket',
      args: appwrite.StorageBucketArgs(name: 'example-bucket'.output()),
      options: pulumi.CustomResourceOptions(provider: provider),
    );

    registerOutputs(<String, Object?>{
      'bucketId': bucket.storageBucketId,
      'bucketName': bucket.name,
    });
  }
}
