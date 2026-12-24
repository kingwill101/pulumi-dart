// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_management_types.dart';

/// The error management.
class const ConnectorMappingErrorManagement({
  /// The error limit allowed while importing data.
  final pulumi.Input<int?>? errorLimit,

  /// The type of error management to use for the mapping.
  required final pulumi.Input<ErrorManagementTypes> errorManagementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorLimit': ?errorLimit,
      'errorManagementType':
          pulumi.Input.mapInputValue<ErrorManagementTypes, String>(
            errorManagementType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorLimit: pulumi.decodeOptionalInput(
        map['errorLimit'],
        pulumi.decodeInt,
      ),
      errorManagementType: pulumi.decodeEnumInput(
        map['errorManagementType'],
        ErrorManagementTypes.fromValue,
      ),
    );
  }
}
