// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_ip_profile_filter.dart';

/// Result data returned by getZeroTrustDeviceIpProfile.
class const GetZeroTrustDeviceIpProfileResult({
  final String? accountId,

  /// The RFC3339Nano timestamp when the Device IP profile was created.
  final String? createdAt,

  /// An optional description of the Device IP profile.
  final String? description,

  /// Whether the Device IP profile is enabled.
  final bool? enabled,
  final GetZeroTrustDeviceIpProfileFilter? filter,

  /// The ID of this resource.
  final String? id,

  /// The wirefilter expression to match registrations. Available values: "identity.name", "identity.email", "identity.groups.id", "identity.groups.name", "identity.groups.email", "identity.saml_attributes".
  final String? match,

  /// A user-friendly name for the Device IP profile.
  final String? name,

  /// The precedence of the Device IP profile. Lower values indicate higher precedence. Device IP profile will be evaluated in ascending order of this field.
  final int? precedence,
  final String? profileId,

  /// The ID of the Subnet.
  final String? subnetId,

  /// The RFC3339Nano timestamp when the Device IP profile was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'match': ?match,
      'name': ?name,
      'precedence': ?precedence,
      'profileId': ?profileId,
      'subnetId': ?subnetId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustDeviceIpProfileFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptional(map['precedence'], pulumi.decodeInt),
      profileId: pulumi.decodeOptional(map['profileId'], pulumi.decodeString),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
