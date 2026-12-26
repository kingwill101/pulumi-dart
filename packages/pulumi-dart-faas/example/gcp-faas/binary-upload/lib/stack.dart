import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_build/pulumi_dart_build.dart' as dart_build;
import 'package:pulumi_dart_faas/pulumi_dart_faas.dart' as faas;

class BinaryUploadStack extends pulumi.Stack {
  late final pulumi.Output<String> url;

  BinaryUploadStack() {
    final config = pulumi.Config();
    final baseImageUri = config.require('baseImageUri');

    final buildBundle = dart_build.DartBuildArchive(
      'build-binary-bundle',
      args: dart_build.DartBuildArgs(
        target: dart_build.DartBuildTarget.executable(
          entryPoint: 'backend/bin/server.dart',
          outputPath: 'build_deploy/bin/server',
          targetOs: dart_build.DartBuildOs.linux,
          targetArch: dart_build.DartBuildArch.x64,
        ),
      ),
    );

    final service = faas.GcpCloudRunDartFunction(
      'hello-binary',
      args: faas.GcpDartFunctionArgs(
        source: faas.DartFunctionSource.archive(
          archive: buildBundle.archive,
          baseImageUri: baseImageUri.input(),
          command: 'bin/server'.input(),
        ),
      ),
    );

    url = service.url;
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() {
    return [pulumi.OutputProperty('url', url)];
  }
}
