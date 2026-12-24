// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EnvironmentAddonsConfig resources.
class const EnvironmentAddonsConfigState({
  /// Flag to enable/disable Analytics.
  final pulumi.Input<bool?>? analyticsEnabled,

  /// The Apigee environment group associated with the Apigee environment,
  /// in the format `organizations/{{org_name}}/environments/{{env_name}}`.
  final pulumi.Input<String?>? envId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsEnabled': ?analyticsEnabled,
      'envId': ?envId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsEnabled: pulumi.decodeOptionalInput(
        map['analyticsEnabled'],
        pulumi.decodeBool,
      ),
      envId: pulumi.decodeOptionalInput(map['envId'], pulumi.decodeString),
    );
  }
}
