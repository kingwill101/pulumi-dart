// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelCloudflaredVirtualNetworkFilter({
  /// UUID of the virtual network.
  final pulumi.Input<String?>? id,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDefault,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// If `true`, only include deleted virtual networks. If `false`, exclude deleted virtual networks. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDeleted,

  /// A user-friendly name for the virtual network.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'isDefault': ?isDefault,
      'isDefaultNetwork': ?isDefaultNetwork,
      'isDeleted': ?isDeleted,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
