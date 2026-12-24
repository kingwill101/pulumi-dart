// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailRoutingDns resources.
class const EmailRoutingDnsState({
  /// The date and time the settings have been created.
  final pulumi.Input<String?>? created,

  /// State of the zone settings for Email Routing.
  final pulumi.Input<bool?>? enabled,

  /// The date and time the settings have been modified.
  final pulumi.Input<String?>? modified,

  /// Domain of your zone.
  final pulumi.Input<String?>? name,

  /// Flag to check if the user skipped the configuration wizard.
  final pulumi.Input<bool?>? skipWizard,

  /// Show the state of your account, and the type or configuration error.
  /// Available values: "ready", "unconfigured", "misconfigured", "misconfigured/locked", "unlocked".
  final pulumi.Input<String?>? status,

  /// Deprecated. When supplied, the response shape differs from the documented default and is not modeled in generated SDKs. Do not rely on this parameter.
  final pulumi.Input<String?>? subdomain,

  /// Whether subaddressing (plus-addressing) is honored when matching incoming mail against routing rules.
  final pulumi.Input<bool?>? supportSubaddress,

  /// Email Routing settings tag. (Deprecated, replaced by Email Routing settings identifier)
  final pulumi.Input<String?>? tag,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'enabled': ?enabled,
      'modified': ?modified,
      'name': ?name,
      'skipWizard': ?skipWizard,
      'status': ?status,
      'subdomain': ?subdomain,
      'supportSubaddress': ?supportSubaddress,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      skipWizard: pulumi.decodeOptionalInput(
        map['skipWizard'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      supportSubaddress: pulumi.decodeOptionalInput(
        map['supportSubaddress'],
        pulumi.decodeBool,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
