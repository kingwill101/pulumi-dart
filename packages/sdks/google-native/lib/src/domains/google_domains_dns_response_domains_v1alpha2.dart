// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ds_record_response_domains_v1alpha2.dart';

/// Deprecated: For more information, see [Cloud Domains feature deprecation](https://cloud.google.com/domains/docs/deprecations/feature-deprecations) Configuration for using the free DNS zone provided by Google Domains as a `Registration`'s `dns_provider`. You cannot configure the DNS zone itself using the API. To configure the DNS zone, go to [Google Domains](https://domains.google/).
class const GoogleDomainsDnsResponseDomainsV1alpha2({
  /// The list of DS records published for this domain. The list is automatically populated when `ds_state` is `DS_RECORDS_PUBLISHED`, otherwise it remains empty.
  required final pulumi.Input<List<DsRecordResponseDomainsV1alpha2>> dsRecords,

  /// The state of DS records for this domain. Used to enable or disable automatic DNSSEC.
  required final pulumi.Input<String> dsState,

  /// A list of name servers that store the DNS zone for this domain. Each name server is a domain name, with Unicode domain names expressed in Punycode format. This field is automatically populated with the name servers assigned to the Google Domains DNS zone.
  required final pulumi.Input<List<String>> nameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dsRecords':
          pulumi.Input.mapInputValue<
            List<DsRecordResponseDomainsV1alpha2>,
            List<Map<String, dynamic>>
          >(
            dsRecords,
            (value) =>
                pulumi.Input.encodeList<
                  DsRecordResponseDomainsV1alpha2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dsState': dsState,
      'nameServers': nameServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dsRecords: pulumi.decodeInput(
        map['dsRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          DsRecordResponseDomainsV1alpha2.fromMap,
        ),
      ),
      dsState: pulumi.decodeInput(map['dsState'], pulumi.decodeString),
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
