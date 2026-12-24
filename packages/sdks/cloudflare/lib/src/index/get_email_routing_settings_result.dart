// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEmailRoutingSettings.
class const GetEmailRoutingSettingsResult({
  /// The date and time the settings have been created.
  final String? created,

  /// State of the zone settings for Email Routing.
  final bool? enabled,

  /// Identifier.
  final String? id,

  /// The date and time the settings have been modified.
  final String? modified,

  /// Domain of your zone.
  final String? name,

  /// Flag to check if the user skipped the configuration wizard.
  final bool? skipWizard,

  /// Show the state of your account, and the type or configuration error.
  /// Available values: "ready", "unconfigured", "misconfigured", "misconfigured/locked", "unlocked".
  final String? status,

  /// Email Routing settings tag. (Deprecated, replaced by Email Routing settings identifier)
  final String? tag,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'enabled': ?enabled,
      'id': ?id,
      'modified': ?modified,
      'name': ?name,
      'skipWizard': ?skipWizard,
      'status': ?status,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      skipWizard: pulumi.decodeOptional(map['skipWizard'], pulumi.decodeBool),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
