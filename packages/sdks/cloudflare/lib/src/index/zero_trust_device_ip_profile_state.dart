// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustDeviceIpProfile resources.
class const ZeroTrustDeviceIpProfileState({
  final pulumi.Input<String?>? accountId,

  /// The RFC3339Nano timestamp when the Device IP profile was created.
  final pulumi.Input<String?>? createdAt,

  /// An optional description of the Device IP profile.
  final pulumi.Input<String?>? description,

  /// Whether the Device IP profile will be applied to matching devices.
  final pulumi.Input<bool?>? enabled,

  /// The wirefilter expression to match registrations. Available values: "identity.name", "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.saml_attributes".
  final pulumi.Input<String?>? match,

  /// A user-friendly name for the Device IP profile.
  final pulumi.Input<String?>? name,

  /// The precedence of the Device IP profile. Lower values indicate higher precedence. Device IP profile will be evaluated in ascending order of this field.
  final pulumi.Input<int?>? precedence,

  /// The ID of the Subnet.
  final pulumi.Input<String?>? subnetId,

  /// The RFC3339Nano timestamp when the Device IP profile was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'enabled': ?enabled,
      'match': ?match,
      'name': ?name,
      'precedence': ?precedence,
      'subnetId': ?subnetId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptionalInput(
        map['precedence'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
