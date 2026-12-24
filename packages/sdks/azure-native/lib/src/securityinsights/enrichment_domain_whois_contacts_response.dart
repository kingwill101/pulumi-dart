// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrichment_domain_whois_contact_response.dart';

/// The set of contacts associated with this domain
class const EnrichmentDomainWhoisContactsResponse({
  /// The admin contact for this whois record
  final pulumi.Input<EnrichmentDomainWhoisContactResponse?>? admin,

  /// The billing contact for this whois record
  final pulumi.Input<EnrichmentDomainWhoisContactResponse?>? billing,

  /// The registrant contact for this whois record
  final pulumi.Input<EnrichmentDomainWhoisContactResponse?>? registrant,

  /// The technical contact for this whois record
  final pulumi.Input<EnrichmentDomainWhoisContactResponse?>? tech,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisContactResponse,
            Map<String, dynamic>
          >(admin, (value) => value.toMap()),
      'billing':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisContactResponse,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'registrant':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisContactResponse,
            Map<String, dynamic>
          >(registrant, (value) => value.toMap()),
      'tech':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisContactResponse,
            Map<String, dynamic>
          >(tech, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptionalObjectInput(
        map['admin'],
        EnrichmentDomainWhoisContactResponse.fromMap,
      ),
      billing: pulumi.decodeOptionalObjectInput(
        map['billing'],
        EnrichmentDomainWhoisContactResponse.fromMap,
      ),
      registrant: pulumi.decodeOptionalObjectInput(
        map['registrant'],
        EnrichmentDomainWhoisContactResponse.fromMap,
      ),
      tech: pulumi.decodeOptionalObjectInput(
        map['tech'],
        EnrichmentDomainWhoisContactResponse.fromMap,
      ),
    );
  }
}
