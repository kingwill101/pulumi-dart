// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_parameters_response.dart';

/// Policy Info in backupInstance
class const PolicyInfoResponse({
  required final pulumi.Input<String> policyId,

  /// Policy parameters for the backup instance
  final pulumi.Input<PolicyParametersResponse?>? policyParameters,
  required final pulumi.Input<String> policyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': policyId,
      'policyParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyParametersResponse,
            Map<String, dynamic>
          >(policyParameters, (value) => value.toMap()),
      'policyVersion': policyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      policyParameters: pulumi.decodeOptionalObjectInput(
        map['policyParameters'],
        PolicyParametersResponse.fromMap,
      ),
      policyVersion: pulumi.decodeInput(
        map['policyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
