// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the Docker image details
class const ContainerImageResponse({
  /// Image pull policy.
  final pulumi.Input<String?>? pullPolicy,

  /// Image pull secrets.
  final pulumi.Input<String?>? pullSecrets,

  /// The Docker image name.
  required final pulumi.Input<String> repository,

  /// The Docker  image tag.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullPolicy': ?pullPolicy,
      'pullSecrets': ?pullSecrets,
      'repository': repository,
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullPolicy: pulumi.decodeOptionalInput(
        map['pullPolicy'],
        pulumi.decodeString,
      ),
      pullSecrets: pulumi.decodeOptionalInput(
        map['pullSecrets'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
