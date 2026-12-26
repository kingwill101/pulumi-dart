import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_docker/index.dart' as pulumi_docker_index;

class DockerStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  DockerStack() {
    final demoImage = pulumi_docker_index.Image(
      'demo-image',
      args: .new(
        imageName: .input('username/image:local'),
        skipPush: .input(true),
        build: .input(
          pulumi_docker_index.DockerBuild(
            dockerfile: .input('Dockerfile'),
            context: .input('.'),
            platform: .input('linux/amd64'),
          ),
        ),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'imageName',
        pulumi.output(demoImage.imageName).apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}
