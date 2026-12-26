import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_build/pulumi_dart_build.dart' as dart_build;

class ServerExeStack extends pulumi.Stack {
  ServerExeStack() {
    final server = dart_build.DartBuildBuilder('server')
        .executable(
          entryPoint: 'bin/server.dart',
          targetOs: dart_build.DartBuildOs.linux,
          targetArch: dart_build.DartBuildArch.x64,
        )
        .workingDirectory('./app')
        .define('GREETING', 'hello from DartBuild')
        .build();

    registerOutputs({
      'outputPath': server.outputPath,
      'stdout': server.stdout,
      'stderr': server.stderr,
    });
  }
}
