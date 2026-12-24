// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Output for the task that validates connection to Azure Database for MySQL and target server requirements
class const ConnectToTargetAzureDbForMySqlTaskOutputResponse({
  /// List of databases on target server
  required final pulumi.Input<List<String>> databases,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Version of the target server
  required final pulumi.Input<String> serverVersion,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Validation errors associated with the task
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': databases,
      'id': id,
      'serverVersion': serverVersion,
      'targetServerBrandVersion': targetServerBrandVersion,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      serverVersion: pulumi.decodeInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
