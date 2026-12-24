// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Environment information of attached environments. Scoring an environment is enabled only if it is attached to a security profile.
class const GoogleCloudApigeeV1SecurityProfileEnvironmentResponse({
  /// Time at which environment was attached to the security profile.
  required final pulumi.Input<String> attachTime,

  /// Name of the environment.
  required final pulumi.Input<String> environment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachTime': attachTime,
      'environment': environment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachTime: pulumi.decodeInput(map['attachTime'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
    );
  }
}
