// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceIpProfilesResult({
  /// The RFC3339Nano timestamp when the Device IP profile was created.
  required final pulumi.Input<String> createdAt,

  /// An optional description of the Device IP profile.
  required final pulumi.Input<String> description,

  /// Whether the Device IP profile is enabled.
  required final pulumi.Input<bool> enabled,

  /// The ID of the Device IP profile.
  required final pulumi.Input<String> id,

  /// The wirefilter expression to match registrations. Available values: "identity.name", "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.saml_attributes".
  required final pulumi.Input<String> match,

  /// A user-friendly name for the Device IP profile.
  required final pulumi.Input<String> name,

  /// The precedence of the Device IP profile. Lower values indicate higher precedence. Device IP profile will be evaluated in ascending order of this field.
  required final pulumi.Input<int> precedence,

  /// The ID of the Subnet.
  required final pulumi.Input<String> subnetId,

  /// The RFC3339Nano timestamp when the Device IP profile was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'enabled': enabled,
      'id': id,
      'match': match,
      'name': name,
      'precedence': precedence,
      'subnetId': subnetId,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeInt),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
