// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_override_args_doc}
/// Arguments for getOverride.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_override_args_doc}
class const GetOverrideArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> overrideId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'organizationId': organizationId,
      'overrideId': overrideId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      overrideId: pulumi.decodeInput(map['overrideId'], pulumi.decodeString),
    );
  }
}
