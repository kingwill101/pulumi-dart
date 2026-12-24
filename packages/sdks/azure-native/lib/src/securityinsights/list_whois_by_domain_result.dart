// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrichment_domain_whois_details_response.dart';

/// Result data returned by listWhoisByDomain.
class const ListWhoisByDomainResult({
  /// The timestamp at which this record was created
  final String? created,

  /// The domain for this whois record
  final String? domain,

  /// The timestamp at which this record will expire
  final String? expires,

  /// The whois record for a given domain
  final EnrichmentDomainWhoisDetailsResponse? parsedWhois,

  /// The hostname of this registrar's whois server
  final String? server,

  /// The timestamp at which this record was last updated
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'domain': ?domain,
      'expires': ?expires,
      'parsedWhois': ?parsedWhois?.toMap(),
      'server': ?server,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      parsedWhois: pulumi.decodeNullableObject(
        map['parsedWhois'],
        EnrichmentDomainWhoisDetailsResponse.fromMap,
      ),
      server: pulumi.decodeOptional(map['server'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
