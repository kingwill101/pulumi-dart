// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_share_resources_get_share_resources_args_doc}
/// Arguments for getShareResources.
/// {@endtemplate}
/// {@macro pulumi_index_get_share_resources_get_share_resources_args_doc}
class const GetShareResourcesArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter share resources by resource_type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  final pulumi.Input<String?>? resourceType,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,

  /// Filter share resources by status.
  /// Available values: "active", "deleting", "deleted".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'maxItems': ?maxItems,
      'resourceType': ?resourceType,
      'shareId': shareId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
