// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_response_error.dart';

/// The detailed status of the long running operation.
class const VirtualNetworkPropertiesResponseOperationStatus({
  /// The error if any from the operation.
  final pulumi.Input<VirtualNetworkPropertiesResponseError?>? error,

  /// The identifier of the operation.
  final pulumi.Input<String?>? operationId,

  /// The status of the operation.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesResponseError,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'operationId': ?operationId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        VirtualNetworkPropertiesResponseError.fromMap,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
