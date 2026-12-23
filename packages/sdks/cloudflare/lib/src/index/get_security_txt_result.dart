// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by getSecurityTxt.
class GetSecurityTxtResult {
  /// Link(s) to a page where security researchers are recognised for their reports.
  final List<String>? acknowledgments;
  /// Canonical URI where the security.txt file is located.
  final List<String>? canonicals;
  /// Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  final List<String>? contacts;
  /// Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  final bool? enabled;
  /// URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  final List<String>? encryptions;
  /// RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  final String? expires;
  /// Link(s) to any security-related job positions.
  final List<String>? hirings;
  /// Identifier.
  final String? id;
  /// Link(s) to where a vulnerability disclosure policy is located.
  final List<String>? policies;
  /// Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  final String? preferredLanguages;
  /// Identifier.
  final String? zoneId;

  /// Creates a new [GetSecurityTxtResult].
  /// [acknowledgments] Link(s) to a page where security researchers are recognised for their reports.
  /// [canonicals] Canonical URI where the security.txt file is located.
  /// [contacts] Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  /// [enabled] Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  /// [encryptions] URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  /// [expires] RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  /// [hirings] Link(s) to any security-related job positions.
  /// [id] Identifier.
  /// [policies] Link(s) to where a vulnerability disclosure policy is located.
  /// [preferredLanguages] Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  /// [zoneId] Identifier.
  const GetSecurityTxtResult({
    this.acknowledgments,
    this.canonicals,
    this.contacts,
    this.enabled,
    this.encryptions,
    this.expires,
    this.hirings,
    this.id,
    this.policies,
    this.preferredLanguages,
    this.zoneId,
  });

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

  factory GetSecurityTxtResult.fromMap(Map<String, dynamic> map) {
    return GetSecurityTxtResult(
      acknowledgments: (() { final guardedValue = map['acknowledgments']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      canonicals: (() { final guardedValue = map['canonicals']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      contacts: (() { final guardedValue = map['contacts']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return guardedValue as bool; })(),
      encryptions: (() { final guardedValue = map['encryptions']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      expires: (() { final guardedValue = map['expires']; if (guardedValue == null) return null; return guardedValue as String; })(),
      hirings: (() { final guardedValue = map['hirings']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      policies: (() { final guardedValue = map['policies']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      preferredLanguages: (() { final guardedValue = map['preferredLanguages']; if (guardedValue == null) return null; return guardedValue as String; })(),
      zoneId: (() { final guardedValue = map['zoneId']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
