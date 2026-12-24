// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Output for task that validates migration input for Azure SQL Database Managed Instance online migration
class const ValidateMigrationInputSqlServerSqlMISyncTaskOutputResponse({
  /// Database identifier
  required final pulumi.Input<String> id,

  /// Name of database
  required final pulumi.Input<String> name,

  /// Errors associated with a selected database object
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
