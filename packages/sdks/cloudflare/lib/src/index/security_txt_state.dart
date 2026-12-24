// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityTxt resources.
class const SecurityTxtState({
  /// Link(s) to a page where security researchers are recognised for their reports.
  final pulumi.Input<List<String>?>? acknowledgments,

  /// Canonical URI where the security.txt file is located.
  final pulumi.Input<List<String>?>? canonicals,

  /// Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  final pulumi.Input<List<String>?>? contacts,

  /// Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  final pulumi.Input<bool?>? enabled,

  /// URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  final pulumi.Input<List<String>?>? encryptions,

  /// RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  final pulumi.Input<String?>? expires,

  /// Link(s) to any security-related job positions.
  final pulumi.Input<List<String>?>? hirings,

  /// Link(s) to where a vulnerability disclosure policy is located.
  final pulumi.Input<List<String>?>? policies,

  /// Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  final pulumi.Input<String?>? preferredLanguages,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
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
      'policies': ?policies,
      'preferredLanguages': ?preferredLanguages,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgments: pulumi.decodeOptionalInput(
        map['acknowledgments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      canonicals: pulumi.decodeOptionalInput(
        map['canonicals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contacts: pulumi.decodeOptionalInput(
        map['contacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryptions: pulumi.decodeOptionalInput(
        map['encryptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeString),
      hirings: pulumi.decodeOptionalInput(
        map['hirings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredLanguages: pulumi.decodeOptionalInput(
        map['preferredLanguages'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
