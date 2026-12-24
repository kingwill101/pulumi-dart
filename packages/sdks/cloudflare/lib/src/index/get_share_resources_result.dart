// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetShareResourcesResult({
  /// When the object was created.
  required final pulumi.Input<String> created,

  /// Share Resource identifier.
  required final pulumi.Input<String> id,

  /// Resource Metadata.
  required final pulumi.Input<String> meta,

  /// When the object was last modified.
  required final pulumi.Input<String> modified,

  /// Account identifier.
  required final pulumi.Input<String> resourceAccountId,

  /// Identifier assigned by the service that owns the shared resource.
  required final pulumi.Input<String> resourceId,

  /// Resource Type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  required final pulumi.Input<String> resourceType,

  /// Resource Version.
  required final pulumi.Input<int> resourceVersion,

  /// Resource Status.
  /// Available values: "active", "deleting", "deleted".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'id': id,
      'meta': meta,
      'modified': modified,
      'resourceAccountId': resourceAccountId,
      'resourceId': resourceId,
      'resourceType': resourceType,
      'resourceVersion': resourceVersion,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeInput(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      resourceAccountId: pulumi.decodeInput(
        map['resourceAccountId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceVersion: pulumi.decodeInput(
        map['resourceVersion'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
