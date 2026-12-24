// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_record_data.dart';
import 'dns_record_settings.dart';

/// {@template pulumi_index_dns_record_dns_record_args_doc}
/// The set of arguments for DnsRecord.
/// {@endtemplate}
/// {@macro pulumi_index_dns_record_dns_record_args_doc}
class const DnsRecordArgs({
  /// Comments or notes about the DNS record. This field has no effect on DNS responses.
  final pulumi.Input<String?>? comment,

  /// A valid IPv4 address.
  final pulumi.Input<String?>? content,

  /// For `type: CAA`: Components of a CAA record.
  final pulumi.Input<DnsRecordData?>? data,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<bool?>? includeShadowMetadata,

  /// DNS record name (or @ for the zone apex) in Punycode.
  required final pulumi.Input<String> name,

  /// Required for MX, SRV and URI records; unused by other record types. Records with lower priorities are preferred.
  final pulumi.Input<double?>? priority,

  /// For `type: A` or `type: AAAA`: Enables private network routing to the origin.
  final pulumi.Input<bool?>? privateRouting,

  /// Whether the record is receiving the performance and security benefits of Cloudflare.
  final pulumi.Input<bool?>? proxied,

  /// Settings for the DNS record.
  final pulumi.Input<DnsRecordSettings?>? settings,

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  final pulumi.Input<List<String>?>? tags,

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means 'automatic'. Value must be between 60 and 86400, with the minimum reduced to 30 for Enterprise zones.
  required final pulumi.Input<double> ttl,

  /// Record type.
  /// Available values: "A", "AAAA", "CNAME", "MX", "NS", "OPENPGPKEY", "PTR", "TXT", "CAA", "CERT", "DNSKEY", "DS", "HTTPS", "LOC", "NAPTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "URI".
  required final pulumi.Input<String> type,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'content': ?content,
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'includeShadowMetadata': ?includeShadowMetadata,
      'name': name,
      'priority': ?priority,
      'privateRouting': ?privateRouting,
      'proxied': ?proxied,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'ttl': ttl,
      'type': type,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      data: pulumi.decodeOptionalObjectInput(
        map['data'],
        DnsRecordData.fromMap,
      ),
      includeShadowMetadata: pulumi.decodeOptionalInput(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      privateRouting: pulumi.decodeOptionalInput(
        map['privateRouting'],
        pulumi.decodeBool,
      ),
      proxied: pulumi.decodeOptionalInput(map['proxied'], pulumi.decodeBool),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DnsRecordSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
