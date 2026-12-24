// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_parameters.dart';

/// Policy Info in backupInstance
class const PolicyInfo({
  required final pulumi.Input<String> policyId,

  /// Policy parameters for the backup instance
  final pulumi.Input<PolicyParameters?>? policyParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': policyId,
      'policyParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyParameters,
            Map<String, dynamic>
          >(policyParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      policyParameters: pulumi.decodeOptionalObjectInput(
        map['policyParameters'],
        PolicyParameters.fromMap,
      ),
    );
  }
}
