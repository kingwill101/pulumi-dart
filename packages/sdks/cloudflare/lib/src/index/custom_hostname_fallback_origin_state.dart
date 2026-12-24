// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomHostnameFallbackOrigin resources.
class const CustomHostnameFallbackOriginState({
  /// This is the time the fallback origin was created.
  final pulumi.Input<String?>? createdAt,

  /// These are errors that were encountered while trying to activate a fallback origin.
  final pulumi.Input<List<String>?>? errors,

  /// Your origin hostname that requests to your custom hostnames will be sent to.
  final pulumi.Input<String?>? origin,

  /// Status of the fallback origin's activation.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deployment*timed*out", "deletion*timed*out".
  final pulumi.Input<String?>? status,

  /// This is the time the fallback origin was updated.
  final pulumi.Input<String?>? updatedAt,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'errors': ?errors,
      'origin': ?origin,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
