// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigContainer({
  /// Arguments passed to the entrypoint.
  final pulumi.Input<List<String>?>? args,

  /// If set, overrides the default ENTRYPOINT specified by the image.
  final pulumi.Input<List<String>?>? commands,

  /// Environment variables passed to the container.
  /// The elements are of the form "KEY=VALUE" for the environment variable "KEY" being given the value "VALUE".
  final pulumi.Input<Map<String, String>?>? env,

  /// Docker image defining the container. This image must be accessible by the config's service account.
  final pulumi.Input<String?>? image,

  /// If set, overrides the USER specified in the image with the given uid.
  final pulumi.Input<int?>? runAsUser,

  /// If set, overrides the default DIR specified by the image.
  final pulumi.Input<String?>? workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'env': ?env,
      'image': ?image,
      'runAsUser': ?runAsUser,
      'workingDir': ?workingDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      runAsUser: pulumi.decodeOptionalInput(map['runAsUser'], pulumi.decodeInt),
      workingDir: pulumi.decodeOptionalInput(
        map['workingDir'],
        pulumi.decodeString,
      ),
    );
  }
}
