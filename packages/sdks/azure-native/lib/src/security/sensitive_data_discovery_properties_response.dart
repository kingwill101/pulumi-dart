// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_status_response.dart';

/// Properties of Sensitive Data Discovery.
class const SensitiveDataDiscoveryPropertiesResponse({
  /// Indicates whether Sensitive Data Discovery should be enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Upon failure or partial success. Additional data describing Sensitive Data Discovery enable/disable operation.
  required final pulumi.Input<OperationStatusResponse> operationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEnabled': ?isEnabled,
      'operationStatus':
          pulumi.Input.mapInputValue<
            OperationStatusResponse,
            Map<String, dynamic>
          >(operationStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      operationStatus: pulumi.decodeObjectInput(
        map['operationStatus'],
        OperationStatusResponse.fromMap,
      ),
    );
  }
}
