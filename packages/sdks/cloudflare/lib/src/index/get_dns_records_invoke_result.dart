// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_records_comment.dart';
import 'get_dns_records_content.dart';
import 'get_dns_records_name.dart';
import 'get_dns_records_result.dart';
import 'get_dns_records_tag.dart';

/// Result data returned by getDnsRecords.
class const GetDnsRecordsInvokeResult({
  final GetDnsRecordsComment? comment,
  final GetDnsRecordsContent? content,

  /// Opaque token for cursor pagination, obtained from `result_info.cursor` of the previous response. An empty value starts cursor pagination. Mutually exclusive with `page` and `prevCursor`.
  final String? cursor,

  /// Direction to order DNS records in.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final bool? includeShadowMetadata,

  /// Whether to match all search requirements or at least one (any). If set to `all`, acts like a logical AND between filters. If set to `any`, acts like a logical OR instead. Note that the interaction between tag filters is controlled by the `tag-match` parameter instead.
  /// Available values: "any", "all".
  final String? match,

  /// Max items to fetch, default: 1000
  final int? maxItems,
  final GetDnsRecordsName? name,

  /// Field to order DNS records by.
  /// Available values: "type", "name", "content", "ttl", "proxied", "created*on", "modified*on".
  final String? order,

  /// Opaque token for requesting the previous page in cursor pagination, obtained from `result_info.prev_cursor` of the previous response. Mutually exclusive with `page` and `cursor`.
  final String? prevCursor,

  /// Whether the record is receiving the performance and security benefits of Cloudflare.
  final bool? proxied,

  /// The items returned by the data source
  final List<GetDnsRecordsResult>? results,

  /// Allows searching in multiple properties of a DNS record simultaneously. This parameter is intended for human users, not automation. Its exact behavior is intentionally left unspecified and is subject to change in the future. This parameter works independently of the `match` setting. For automated searches, please use the other available parameters.
  final String? search,

  /// Filters the response to records at or below the specified NS delegation name. NS, DS, and NSEC records at the delegation name are excluded because they are not shadowed by that delegation. Those record types are included only when they exist below the delegation. The value must be a non-apex subdomain of the zone. Requires `include_shadow_metadata=true`. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final String? shadowedByName,

  /// Returns NS records that shadow the given name, searching at the name itself and each of its ancestor names within the zone, excluding the zone apex. The value must be a subdomain of the zone; the zone apex is not accepted. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final String? shadowingName,
  final GetDnsRecordsTag? tag,

  /// Whether to match all tag search requirements or at least one (any). If set to `all`, acts like a logical AND between tag filters. If set to `any`, acts like a logical OR instead. Note that the regular `match` parameter is still used to combine the resulting condition with other filters that aren't related to tags. The legacy `tag-match` parameter is an alias for this parameter.
  /// Available values: "any", "all".
  final String? tagMatch,

  /// Record type.
  /// Available values: "A", "AAAA", "CAA", "CERT", "CNAME", "DNSKEY", "DS", "HTTPS", "LOC", "MX", "NAPTR", "NS", "OPENPGPKEY", "PTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "TXT", "URI".
  final String? type,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment?.toMap(),
      'content': ?content?.toMap(),
      'cursor': ?cursor,
      'direction': ?direction,
      'includeShadowMetadata': ?includeShadowMetadata,
      'match': ?match,
      'maxItems': ?maxItems,
      'name': ?name?.toMap(),
      'order': ?order,
      'prevCursor': ?prevCursor,
      'proxied': ?proxied,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDnsRecordsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'search': ?search,
      'shadowedByName': ?shadowedByName,
      'shadowingName': ?shadowingName,
      'tag': ?tag?.toMap(),
      'tagMatch': ?tagMatch,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeNullableObject(
        map['comment'],
        GetDnsRecordsComment.fromMap,
      ),
      content: pulumi.decodeNullableObject(
        map['content'],
        GetDnsRecordsContent.fromMap,
      ),
      cursor: pulumi.decodeOptional(map['cursor'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      includeShadowMetadata: pulumi.decodeOptional(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeNullableObject(map['name'], GetDnsRecordsName.fromMap),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      prevCursor: pulumi.decodeOptional(map['prevCursor'], pulumi.decodeString),
      proxied: pulumi.decodeOptional(map['proxied'], pulumi.decodeBool),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetDnsRecordsResult.fromMap),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      shadowedByName: pulumi.decodeOptional(
        map['shadowedByName'],
        pulumi.decodeString,
      ),
      shadowingName: pulumi.decodeOptional(
        map['shadowingName'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeNullableObject(map['tag'], GetDnsRecordsTag.fromMap),
      tagMatch: pulumi.decodeOptional(map['tagMatch'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
