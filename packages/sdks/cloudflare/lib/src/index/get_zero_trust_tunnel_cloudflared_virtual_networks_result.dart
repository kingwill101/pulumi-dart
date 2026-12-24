// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelCloudflaredVirtualNetworksResult({
  /// Optional remark describing the virtual network.
  required final pulumi.Input<String> comment,

  /// Timestamp of when the resource was created.
  required final pulumi.Input<String> createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  required final pulumi.Input<String> deletedAt,

  /// UUID of the virtual network.
  required final pulumi.Input<String> id,

  /// If `true`, this virtual network is the default for the account.
  required final pulumi.Input<bool> isDefaultNetwork,

  /// A user-friendly name for the virtual network.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'createdAt': createdAt,
      'deletedAt': deletedAt,
      'id': id,
      'isDefaultNetwork': isDefaultNetwork,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isDefaultNetwork: pulumi.decodeInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
