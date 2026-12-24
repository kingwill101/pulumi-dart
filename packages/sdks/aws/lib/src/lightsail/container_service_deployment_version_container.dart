// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerServiceDeploymentVersionContainer({
  /// Launch command for the container. A list of strings.
  final pulumi.Input<List<String>?>? commands,

  /// Name of the container.
  required final pulumi.Input<String> containerName,

  /// Key-value map of the environment variables of the container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Name of the image used for the container. Container images sourced from your Lightsail container service, that are registered and stored on your service, start with a colon (`:`). For example, `:container-service-1.mystaticwebsite.1`. Container images sourced from a public registry like Docker Hub don't start with a colon. For example, `nginx:latest` or `nginx`.
  required final pulumi.Input<String> image,

  /// Key-value map of the open firewall ports of the container. Valid values: `HTTP`, `HTTPS`, `TCP`, `UDP`.
  final pulumi.Input<Map<String, String>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'containerName': containerName,
      'environment': ?environment,
      'image': image,
      'ports': ?ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
