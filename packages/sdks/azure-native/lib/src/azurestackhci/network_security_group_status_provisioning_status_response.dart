// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// network security group provisioning status
class const NetworkSecurityGroupStatusProvisioningStatusResponse({
  /// The ID of the operation performed on the network security group
  final pulumi.Input<String?>? operationId,

  /// The status of the operation performed on the network security group [Succeeded, Failed, InProgress]
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operationId': ?operationId, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
