// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_security_txt_security_txt_args_doc}
/// The set of arguments for SecurityTxt.
/// {@endtemplate}
/// {@macro pulumi_index_security_txt_security_txt_args_doc}
class SecurityTxtArgs {
  /// Link(s) to a page where security researchers are recognised for their reports.
  final pulumi.Input<List<String>?>? acknowledgments;
  /// Canonical URI where the security.txt file is located.
  final pulumi.Input<List<String>?>? canonicals;
  /// Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  final pulumi.Input<List<String>> contacts;
  /// Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  final pulumi.Input<bool> enabled;
  /// URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  final pulumi.Input<List<String>?>? encryptions;
  /// RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  final pulumi.Input<String> expires;
  /// Link(s) to any security-related job positions.
  final pulumi.Input<List<String>?>? hirings;
  /// Link(s) to where a vulnerability disclosure policy is located.
  final pulumi.Input<List<String>?>? policies;
  /// Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  final pulumi.Input<String?>? preferredLanguages;
  /// Identifier.
  final pulumi.Input<String> zoneId;

  /// Creates a new [SecurityTxtArgs].
  /// [acknowledgments] Link(s) to a page where security researchers are recognised for their reports.
  /// [canonicals] Canonical URI where the security.txt file is located.
  /// [contacts] Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  /// [enabled] Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  /// [encryptions] URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  /// [expires] RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  /// [hirings] Link(s) to any security-related job positions.
  /// [policies] Link(s) to where a vulnerability disclosure policy is located.
  /// [preferredLanguages] Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  /// [zoneId] Identifier.
  const SecurityTxtArgs({
    this.acknowledgments,
    this.canonicals,
    required this.contacts,
    required this.enabled,
    this.encryptions,
    required this.expires,
    this.hirings,
    this.policies,
    this.preferredLanguages,
    required this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgments': ?acknowledgments,
      'canonicals': ?canonicals,
      'contacts': contacts,
      'enabled': enabled,
      'encryptions': ?encryptions,
      'expires': expires,
      'hirings': ?hirings,
      'policies': ?policies,
      'preferredLanguages': ?preferredLanguages,
      'zoneId': zoneId,
    };
  }

  factory SecurityTxtArgs.fromMap(Map<String, dynamic> map) {
    return SecurityTxtArgs(
      acknowledgments: (() { final guardedValue = map['acknowledgments']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      canonicals: (() { final guardedValue = map['canonicals']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      contacts: pulumi.Input.fromValue((map['contacts'] as List).cast<String>()),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      encryptions: (() { final guardedValue = map['encryptions']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      expires: pulumi.Input.fromValue(map['expires'] as String),
      hirings: (() { final guardedValue = map['hirings']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      policies: (() { final guardedValue = map['policies']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      preferredLanguages: (() { final guardedValue = map['preferredLanguages']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      zoneId: pulumi.Input.fromValue(map['zoneId'] as String),
    );
  }
}
