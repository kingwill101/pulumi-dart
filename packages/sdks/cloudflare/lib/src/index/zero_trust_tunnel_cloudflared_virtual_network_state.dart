// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustTunnelCloudflaredVirtualNetwork resources.
class const ZeroTrustTunnelCloudflaredVirtualNetworkState({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// Optional remark describing the virtual network.
  final pulumi.Input<String?>? comment,

  /// Timestamp of when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final pulumi.Input<String?>? deletedAt,

  /// If `true`, this virtual network is the default for the account.
  final pulumi.Input<bool?>? isDefault,

  /// If `true`, this virtual network is the default for the account.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// A user-friendly name for the virtual network.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'isDefault': ?isDefault,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
