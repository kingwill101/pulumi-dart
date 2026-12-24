// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ShareResource resources.
class const ShareResourceState({
  /// Account identifier.
  final pulumi.Input<String?>? accountId,

  /// When the object was created.
  final pulumi.Input<String?>? created,

  /// Resource Metadata.
  final pulumi.Input<String?>? meta,

  /// When the object was last modified.
  final pulumi.Input<String?>? modified,

  /// The account that owns the resource. Must match the `accountId` in the path.
  final pulumi.Input<String?>? resourceAccountId,

  /// Identifier assigned by the service that owns the shared resource.
  final pulumi.Input<String?>? resourceId,

  /// Resource Type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  final pulumi.Input<String?>? resourceType,

  /// Resource Version.
  final pulumi.Input<int?>? resourceVersion,

  /// Share identifier tag.
  final pulumi.Input<String?>? shareId,

  /// Resource Status.
  /// Available values: "active", "deleting", "deleted".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'meta': ?meta,
      'modified': ?modified,
      'resourceAccountId': ?resourceAccountId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'resourceVersion': ?resourceVersion,
      'shareId': ?shareId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      resourceAccountId: pulumi.decodeOptionalInput(
        map['resourceAccountId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeInt,
      ),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
