// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomHostnameFallbackOrigin.
class const GetCustomHostnameFallbackOriginResult({
  /// This is the time the fallback origin was created.
  final String? createdAt,

  /// These are errors that were encountered while trying to activate a fallback origin.
  final List<String>? errors,

  /// Identifier.
  final String? id,

  /// Your origin hostname that requests to your custom hostnames will be sent to.
  final String? origin,

  /// Status of the fallback origin's activation.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deployment*timed*out", "deletion*timed*out".
  final String? status,

  /// This is the time the fallback origin was updated.
  final String? updatedAt,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'errors': ?errors,
      'id': ?id,
      'origin': ?origin,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      origin: pulumi.decodeOptional(map['origin'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
