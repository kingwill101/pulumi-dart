import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_components/pulumi_dart_cookbook_components.dart';

/// Provisions the long lived Cloud Storage bucket used by a Pulumi backend.
///
/// Pulumi backend selection and state migration happen through the Pulumi CLI,
/// so this stack only owns the bucket. The bucket deliberately does not use
/// `forceDestroy`; state objects should block an accidental teardown.
class RemoteBackendStack extends pulumi.Stack {
  RemoteBackendStack() {
    final config = pulumi.Config();
    final provider = cookbookProvider(config);
    if (provider == CookbookProvider.aws) {
      _createAws(config);
      return;
    }

    final gcpConfig = pulumi.Config('gcp');
    final projectId = gcpConfig.require('project');
    final region = gcpConfig.get('region') ?? 'asia-northeast1';
    final bucketName = config.get('bucketName') ?? '$projectId-tfstate';

    final stateBucket = GcpObjectStore(
      'pulumi-state',
      project: projectId.output(),
      location: region.output(),
      bucketName: bucketName.output(),
      forceDestroy: false.output(),
    );

    registerOutputs({
      'provider': 'gcp'.output(),
      'project_id': projectId.output(),
      'bucket_name': stateBucket.name,
      'backend_url': stateBucket.uri,
      'region': region.output(),
    });
  }

  void _createAws(pulumi.Config config) {
    final region = config.get('region') ?? 'us-east-1';
    final bucketName =
        config.get('bucketName') ??
        'pulumi-dart-cookbook-${pulumi.Deployment.instance.stackName}-state';
    final stateBucket = AwsObjectStore(
      'pulumi-state',
      bucketName: bucketName.output(),
      region: region.output(),
      forceDestroy: false.output(),
    );
    registerOutputs({
      'provider': 'aws'.output(),
      'bucket_name': stateBucket.name,
      'backend_url': stateBucket.uri,
      'region': region.output(),
    });
  }
}
