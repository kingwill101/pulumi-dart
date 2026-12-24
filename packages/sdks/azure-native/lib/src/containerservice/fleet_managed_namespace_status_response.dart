// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Status information for the fleet managed namespace.
class const FleetManagedNamespaceStatusResponse({
  /// The last operation error of the fleet managed namespace
  required final pulumi.Input<ErrorDetailResponse> lastOperationError,

  /// The last operation ID for the fleet managed namespace
  required final pulumi.Input<String> lastOperationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastOperationError':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            lastOperationError,
            (value) => value.toMap(),
          ),
      'lastOperationId': lastOperationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastOperationError: pulumi.decodeObjectInput(
        map['lastOperationError'],
        ErrorDetailResponse.fromMap,
      ),
      lastOperationId: pulumi.decodeInput(
        map['lastOperationId'],
        pulumi.decodeString,
      ),
    );
  }
}
