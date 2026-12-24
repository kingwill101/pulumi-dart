// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ShareResource({
  /// Resource Metadata.
  required final pulumi.Input<String> meta,

  /// The account that owns the resource. Must match the `accountId` in the path.
  required final pulumi.Input<String> resourceAccountId,

  /// Identifier assigned by the service that owns the shared resource.
  required final pulumi.Input<String> resourceId,

  /// Resource Type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meta': meta,
      'resourceAccountId': resourceAccountId,
      'resourceId': resourceId,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
