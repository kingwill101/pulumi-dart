// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkStatusResponseProvisioningStatus({
  /// The ID of the operation performed on the virtual network
  final pulumi.Input<String?>? operationId,

  /// The status of the operation performed on the virtual network [Succeeded, Failed, InProgress]
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operationId': ?operationId, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
