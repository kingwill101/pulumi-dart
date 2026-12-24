// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Machine Identity details used for Sql IaaS extension configurations.
class const VirtualMachineIdentity({
  /// ARM Resource Id of the identity. Only required when UserAssigned identity is selected.
  final pulumi.Input<String?>? resourceId,

  /// Identity type of the virtual machine. Specify None to opt-out of Managed Identities.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': ?resourceId, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
