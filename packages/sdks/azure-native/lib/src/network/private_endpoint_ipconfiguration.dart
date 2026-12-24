// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An IP Configuration of the private endpoint.
class const PrivateEndpointIPConfiguration({
  /// The ID of a group obtained from the remote resource that this private endpoint should connect to.
  final pulumi.Input<String?>? groupId,

  /// The member name of a group obtained from the remote resource that this private endpoint should connect to.
  final pulumi.Input<String?>? memberName,

  /// The name of the resource that is unique within a resource group.
  final pulumi.Input<String?>? name,

  /// A private ip address obtained from the private endpoint's subnet.
  final pulumi.Input<String?>? privateIPAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'memberName': ?memberName,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      memberName: pulumi.decodeOptionalInput(
        map['memberName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
