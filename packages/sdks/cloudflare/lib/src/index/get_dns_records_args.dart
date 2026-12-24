// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_records_comment.dart';
import 'get_dns_records_content.dart';
import 'get_dns_records_name.dart';
import 'get_dns_records_tag.dart';

/// {@template pulumi_index_get_dns_records_get_dns_records_args_doc}
/// Arguments for getDnsRecords.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_records_get_dns_records_args_doc}
class const GetDnsRecordsArgs({
  final pulumi.Input<GetDnsRecordsComment?>? comment,
  final pulumi.Input<GetDnsRecordsContent?>? content,

  /// Opaque token for cursor pagination, obtained from `result_info.cursor` of the previous response. An empty value starts cursor pagination. Mutually exclusive with `page` and `prevCursor`.
  final pulumi.Input<String?>? cursor,

  /// Direction to order DNS records in.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<bool?>? includeShadowMetadata,

  /// Whether to match all search requirements or at least one (any). If set to `all`, acts like a logical AND between filters. If set to `any`, acts like a logical OR instead. Note that the interaction between tag filters is controlled by the `tag-match` parameter instead.
  /// Available values: "any", "all".
  final pulumi.Input<String?>? match,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<GetDnsRecordsName?>? name,

  /// Field to order DNS records by.
  /// Available values: "type", "name", "content", "ttl", "proxied", "created*on", "modified*on".
  final pulumi.Input<String?>? order,

  /// Opaque token for requesting the previous page in cursor pagination, obtained from `result_info.prev_cursor` of the previous response. Mutually exclusive with `page` and `cursor`.
  final pulumi.Input<String?>? prevCursor,

  /// Whether the record is receiving the performance and security benefits of Cloudflare.
  final pulumi.Input<bool?>? proxied,

  /// Allows searching in multiple properties of a DNS record simultaneously. This parameter is intended for human users, not automation. Its exact behavior is intentionally left unspecified and is subject to change in the future. This parameter works independently of the `match` setting. For automated searches, please use the other available parameters.
  final pulumi.Input<String?>? search,

  /// Filters the response to records at or below the specified NS delegation name. NS, DS, and NSEC records at the delegation name are excluded because they are not shadowed by that delegation. Those record types are included only when they exist below the delegation. The value must be a non-apex subdomain of the zone. Requires `include_shadow_metadata=true`. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<String?>? shadowedByName,

  /// Returns NS records that shadow the given name, searching at the name itself and each of its ancestor names within the zone, excluding the zone apex. The value must be a subdomain of the zone; the zone apex is not accepted. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<String?>? shadowingName,
  final pulumi.Input<GetDnsRecordsTag?>? tag,

  /// Whether to match all tag search requirements or at least one (any). If set to `all`, acts like a logical AND between tag filters. If set to `any`, acts like a logical OR instead. Note that the regular `match` parameter is still used to combine the resulting condition with other filters that aren't related to tags. The legacy `tag-match` parameter is an alias for this parameter.
  /// Available values: "any", "all".
  final pulumi.Input<String?>? tagMatch,

  /// Record type.
  /// Available values: "A", "AAAA", "CAA", "CERT", "CNAME", "DNSKEY", "DS", "HTTPS", "LOC", "MX", "NAPTR", "NS", "OPENPGPKEY", "PTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "TXT", "URI".
  final pulumi.Input<String?>? type,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment':
          ?pulumi.Input.mapOptionalInputValue<
            GetDnsRecordsComment,
            Map<String, dynamic>
          >(comment, (value) => value.toMap()),
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            GetDnsRecordsContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'cursor': ?cursor,
      'direction': ?direction,
      'includeShadowMetadata': ?includeShadowMetadata,
      'match': ?match,
      'maxItems': ?maxItems,
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            GetDnsRecordsName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'order': ?order,
      'prevCursor': ?prevCursor,
      'proxied': ?proxied,
      'search': ?search,
      'shadowedByName': ?shadowedByName,
      'shadowingName': ?shadowingName,
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            GetDnsRecordsTag,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
      'tagMatch': ?tagMatch,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalObjectInput(
        map['comment'],
        GetDnsRecordsComment.fromMap,
      ),
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        GetDnsRecordsContent.fromMap,
      ),
      cursor: pulumi.decodeOptionalInput(map['cursor'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      includeShadowMetadata: pulumi.decodeOptionalInput(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        GetDnsRecordsName.fromMap,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      prevCursor: pulumi.decodeOptionalInput(
        map['prevCursor'],
        pulumi.decodeString,
      ),
      proxied: pulumi.decodeOptionalInput(map['proxied'], pulumi.decodeBool),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      shadowedByName: pulumi.decodeOptionalInput(
        map['shadowedByName'],
        pulumi.decodeString,
      ),
      shadowingName: pulumi.decodeOptionalInput(
        map['shadowingName'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        GetDnsRecordsTag.fromMap,
      ),
      tagMatch: pulumi.decodeOptionalInput(
        map['tagMatch'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
