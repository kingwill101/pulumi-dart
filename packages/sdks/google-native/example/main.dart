import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_google_native/storage.dart'
    as pulumi_google_native_storage;

class GoogleNativeStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GoogleNativeStack() {
    final config = pulumi.Config();
    final project0 = config.require('project');
    final bucketName = config.require('bucketName');
    final bucket = pulumi_google_native_storage.Bucket(
      'bucket',
      args: .new(
        name: .input(bucketName),
        project: .input(project0),
        location: .input('US'),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'bucketName',
        pulumi.output(bucket.name).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GoogleNativeStack());
}
