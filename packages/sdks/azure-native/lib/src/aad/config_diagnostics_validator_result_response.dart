// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_diagnostics_validator_result_issue_response.dart';

/// Config Diagnostics validator result data
class ConfigDiagnosticsValidatorResultResponse {
  /// List of resource config validation issues.
  final pulumi.Input<List<ConfigDiagnosticsValidatorResultIssueResponse>?>?
  issues;

  /// Replica set location and subnet name
  final pulumi.Input<String?>? replicaSetSubnetDisplayName;

  /// Status for individual validator after running diagnostics.
  final pulumi.Input<String?>? status;

  /// Validator identifier
  final pulumi.Input<String?>? validatorId;

  /// Creates a new [ConfigDiagnosticsValidatorResultResponse].
  /// [issues] List of resource config validation issues.
  /// [replicaSetSubnetDisplayName] Replica set location and subnet name
  /// [status] Status for individual validator after running diagnostics.
  /// [validatorId] Validator identifier
  new({
    this.issues,
    this.replicaSetSubnetDisplayName,
    pulumi.Input<String?>? status,
    this.validatorId,
  }) : status = status ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issues':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigDiagnosticsValidatorResultIssueResponse>,
            List<Map<String, dynamic>>
          >(
            issues,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigDiagnosticsValidatorResultIssueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaSetSubnetDisplayName': ?replicaSetSubnetDisplayName,
      'status': ?status,
      'validatorId': ?validatorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issues: pulumi.decodeOptionalInput(
        map['issues'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigDiagnosticsValidatorResultIssueResponse.fromMap,
        ),
      ),
      replicaSetSubnetDisplayName: pulumi.decodeOptionalInput(
        map['replicaSetSubnetDisplayName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      validatorId: pulumi.decodeOptionalInput(
        map['validatorId'],
        pulumi.decodeString,
      ),
    );
  }
}
