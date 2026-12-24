// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The registrar associated with this domain
class const EnrichmentDomainWhoisRegistrarDetailsResponse({
  /// This registrar's abuse contact email
  final pulumi.Input<String?>? abuseContactEmail,

  /// This registrar's abuse contact phone number
  final pulumi.Input<String?>? abuseContactPhone,

  /// This registrar's Internet Assigned Numbers Authority id
  final pulumi.Input<String?>? ianaId,

  /// The name of this registrar
  final pulumi.Input<String?>? name,

  /// This registrar's URL
  final pulumi.Input<String?>? url,

  /// The hostname of this registrar's whois server
  final pulumi.Input<String?>? whoisServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abuseContactEmail': ?abuseContactEmail,
      'abuseContactPhone': ?abuseContactPhone,
      'ianaId': ?ianaId,
      'name': ?name,
      'url': ?url,
      'whoisServer': ?whoisServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abuseContactEmail: pulumi.decodeOptionalInput(
        map['abuseContactEmail'],
        pulumi.decodeString,
      ),
      abuseContactPhone: pulumi.decodeOptionalInput(
        map['abuseContactPhone'],
        pulumi.decodeString,
      ),
      ianaId: pulumi.decodeOptionalInput(map['ianaId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      whoisServer: pulumi.decodeOptionalInput(
        map['whoisServer'],
        pulumi.decodeString,
      ),
    );
  }
}
