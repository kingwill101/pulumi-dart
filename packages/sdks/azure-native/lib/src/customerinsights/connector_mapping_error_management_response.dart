// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The error management.
class const ConnectorMappingErrorManagementResponse({
  /// The error limit allowed while importing data.
  final pulumi.Input<int?>? errorLimit,

  /// The type of error management to use for the mapping.
  required final pulumi.Input<String> errorManagementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorLimit': ?errorLimit,
      'errorManagementType': errorManagementType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorLimit: pulumi.decodeOptionalInput(
        map['errorLimit'],
        pulumi.decodeInt,
      ),
      errorManagementType: pulumi.decodeInput(
        map['errorManagementType'],
        pulumi.decodeString,
      ),
    );
  }
}
