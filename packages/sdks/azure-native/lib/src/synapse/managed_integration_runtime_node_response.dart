// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_integration_runtime_error_response.dart';

/// Properties of integration runtime node.
class const ManagedIntegrationRuntimeNodeResponse({
  /// The errors that occurred on this integration runtime node.
  final pulumi.Input<List<ManagedIntegrationRuntimeErrorResponse>?>? errors,

  /// The managed integration runtime node id.
  required final pulumi.Input<String> nodeId,

  /// The managed integration runtime node status.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedIntegrationRuntimeErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedIntegrationRuntimeErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeId': nodeId,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedIntegrationRuntimeErrorResponse.fromMap,
        ),
      ),
      nodeId: pulumi.decodeInput(map['nodeId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
