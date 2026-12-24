// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An IP Configuration of the private endpoint.
class const PrivateEndpointIPConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The ID of a group obtained from the remote resource that this private endpoint should connect to.
  final pulumi.Input<String?>? groupId,

  /// The member name of a group obtained from the remote resource that this private endpoint should connect to.
  final pulumi.Input<String?>? memberName,

  /// The name of the resource that is unique within a resource group.
  final pulumi.Input<String?>? name,

  /// A private ip address obtained from the private endpoint's subnet.
  final pulumi.Input<String?>? privateIPAddress,

  /// The resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'groupId': ?groupId,
      'memberName': ?memberName,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
