// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_record_filter.dart';

/// {@template pulumi_index_get_dns_record_get_dns_record_args_doc}
/// Arguments for getDnsRecord.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_record_get_dns_record_args_doc}
class const GetDnsRecordArgs({
  /// Identifier.
  final pulumi.Input<String?>? dnsRecordId,
  final pulumi.Input<GetDnsRecordFilter?>? filter,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<bool?>? includeShadowMetadata,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecordId': ?dnsRecordId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetDnsRecordFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includeShadowMetadata': ?includeShadowMetadata,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecordId: pulumi.decodeOptionalInput(
        map['dnsRecordId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetDnsRecordFilter.fromMap,
      ),
      includeShadowMetadata: pulumi.decodeOptionalInput(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
