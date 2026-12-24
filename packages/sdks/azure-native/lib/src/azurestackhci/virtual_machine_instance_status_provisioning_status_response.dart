// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual machine instance provisioning status.
class const VirtualMachineInstanceStatusProvisioningStatusResponse({
  /// The ID of the operation performed on the virtual machine instance
  final pulumi.Input<String?>? operationId,

  /// The status of the operation performed on the virtual machine instance [Succeeded, Failed, InProgress]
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
