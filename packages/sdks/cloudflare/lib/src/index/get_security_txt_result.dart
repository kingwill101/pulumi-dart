// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecurityTxt.
class const GetSecurityTxtResult({
  /// Link(s) to a page where security researchers are recognised for their reports.
  final List<String>? acknowledgments,

  /// Canonical URI where the security.txt file is located.
  final List<String>? canonicals,

  /// Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  final List<String>? contacts,

  /// Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  final bool? enabled,

  /// URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  final List<String>? encryptions,

  /// RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  final String? expires,

  /// Link(s) to any security-related job positions.
  final List<String>? hirings,

  /// Identifier.
  final String? id,

  /// Link(s) to where a vulnerability disclosure policy is located.
  final List<String>? policies,

  /// Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  final String? preferredLanguages,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgments': ?acknowledgments,
      'canonicals': ?canonicals,
      'contacts': ?contacts,
      'enabled': ?enabled,
      'encryptions': ?encryptions,
      'expires': ?expires,
      'hirings': ?hirings,
      'id': ?id,
      'policies': ?policies,
      'preferredLanguages': ?preferredLanguages,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgments: pulumi.decodeOptional(
        map['acknowledgments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      canonicals: pulumi.decodeOptional(
        map['canonicals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contacts: pulumi.decodeOptional(
        map['contacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      encryptions: pulumi.decodeOptional(
        map['encryptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      hirings: pulumi.decodeOptional(
        map['hirings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredLanguages: pulumi.decodeOptional(
        map['preferredLanguages'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
