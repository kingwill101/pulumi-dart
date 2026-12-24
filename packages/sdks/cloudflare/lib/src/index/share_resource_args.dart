// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_share_resource_share_resource_args_doc}
/// The set of arguments for ShareResource.
/// {@endtemplate}
/// {@macro pulumi_index_share_resource_share_resource_args_doc}
class const ShareResourceArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Resource Metadata.
  required final pulumi.Input<String> meta,

  /// The account that owns the resource. Must match the `accountId` in the path.
  required final pulumi.Input<String> resourceAccountId,

  /// Identifier assigned by the service that owns the shared resource.
  required final pulumi.Input<String> resourceId,

  /// Resource Type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  required final pulumi.Input<String> resourceType,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'meta': meta,
      'resourceAccountId': resourceAccountId,
      'resourceId': resourceId,
      'resourceType': resourceType,
      'shareId': shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      meta: pulumi.decodeInput(map['meta'], pulumi.decodeString),
      resourceAccountId: pulumi.decodeInput(
        map['resourceAccountId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
    );
  }
}
