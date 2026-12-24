// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrichment_domain_whois_contacts_response.dart';
import 'enrichment_domain_whois_registrar_details_response.dart';

/// The whois record for a given domain
class const EnrichmentDomainWhoisDetailsResponse({
  /// The set of contacts associated with this domain
  final pulumi.Input<EnrichmentDomainWhoisContactsResponse?>? contacts,

  /// A list of name servers associated with this domain
  final pulumi.Input<List<String>?>? nameServers,

  /// The registrar associated with this domain
  final pulumi.Input<EnrichmentDomainWhoisRegistrarDetailsResponse?>? registrar,

  /// The set of status flags for this whois record
  final pulumi.Input<List<String>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contacts':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisContactsResponse,
            Map<String, dynamic>
          >(contacts, (value) => value.toMap()),
      'nameServers': ?nameServers,
      'registrar':
          ?pulumi.Input.mapOptionalInputValue<
            EnrichmentDomainWhoisRegistrarDetailsResponse,
            Map<String, dynamic>
          >(registrar, (value) => value.toMap()),
      'statuses': ?statuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contacts: pulumi.decodeOptionalObjectInput(
        map['contacts'],
        EnrichmentDomainWhoisContactsResponse.fromMap,
      ),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      registrar: pulumi.decodeOptionalObjectInput(
        map['registrar'],
        EnrichmentDomainWhoisRegistrarDetailsResponse.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
