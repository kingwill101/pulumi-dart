// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node type fault simulation object with status.
class const NodeTypeFaultSimulationResponse({
  /// Node type name.
  final pulumi.Input<String?>? nodeTypeName,

  /// Current or latest asynchronous operation identifier on the node type.
  final pulumi.Input<String?>? operationId,

  /// Current or latest asynchronous operation status on the node type
  required final pulumi.Input<String> operationStatus,

  /// Fault simulation status
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeTypeName': ?nodeTypeName,
      'operationId': ?operationId,
      'operationStatus': operationStatus,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeTypeName: pulumi.decodeOptionalInput(
        map['nodeTypeName'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      operationStatus: pulumi.decodeInput(
        map['operationStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
