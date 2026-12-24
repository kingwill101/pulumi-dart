// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkSecurityPerimeterProfile.
class const GetNetworkSecurityPerimeterProfileResult({
  /// Version number that increases with every update to access rules within the profile.
  final String? accessRulesVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Version number that increases with every update to diagnostic settings within the profile.
  final String? diagnosticSettingsVersion,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRulesVersion': ?accessRulesVersion,
      'azureApiVersion': ?azureApiVersion,
      'diagnosticSettingsVersion': ?diagnosticSettingsVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRulesVersion: pulumi.decodeOptional(
        map['accessRulesVersion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      diagnosticSettingsVersion: pulumi.decodeOptional(
        map['diagnosticSettingsVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
