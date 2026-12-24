// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ds_record_response_domains_v1alpha2.dart';

/// Configuration for an arbitrary DNS provider.
class const CustomDnsResponseDomainsV1alpha2({
  /// The list of DS records for this domain, which are used to enable DNSSEC. The domain's DNS provider can provide the values to set here. If this field is empty, DNSSEC is disabled.
  required final pulumi.Input<List<DsRecordResponseDomainsV1alpha2>> dsRecords,

  /// A list of name servers that store the DNS zone for this domain. Each name server is a domain name, with Unicode domain names expressed in Punycode format.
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
      nameServers: pulumi.decodeInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
