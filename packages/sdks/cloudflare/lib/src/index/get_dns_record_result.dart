// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_record_data.dart';
import 'get_dns_record_filter.dart';
import 'get_dns_record_meta.dart';
import 'get_dns_record_settings.dart';

/// Result data returned by getDnsRecord.
class const GetDnsRecordResult({
  /// Comments or notes about the DNS record. This field has no effect on DNS responses.
  final String? comment,

  /// When the record comment was last modified. Omitted if there is no comment.
  final String? commentModifiedOn,

  /// A valid IPv4 address.
  final String? content,
  final String? createdOn,
  final GetDnsRecordData? data,

  /// Identifier.
  final String? dnsRecordId,
  final GetDnsRecordFilter? filter,
  final String? id,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final bool? includeShadowMetadata,
  final GetDnsRecordMeta? meta,
  final String? modifiedOn,
  final String? name,
  final double? priority,
  final bool? privateRouting,
  final bool? proxiable,
  final bool? proxied,
  final GetDnsRecordSettings? settings,
  final List<String>? tags,
  final String? tagsModifiedOn,
  final double? ttl,
  final String? type,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'commentModifiedOn': ?commentModifiedOn,
      'content': ?content,
      'createdOn': ?createdOn,
      'data': ?data?.toMap(),
      'dnsRecordId': ?dnsRecordId,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'includeShadowMetadata': ?includeShadowMetadata,
      'meta': ?meta?.toMap(),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'priority': ?priority,
      'privateRouting': ?privateRouting,
      'proxiable': ?proxiable,
      'proxied': ?proxied,
      'settings': ?settings?.toMap(),
      'tags': ?tags,
      'tagsModifiedOn': ?tagsModifiedOn,
      'ttl': ?ttl,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      commentModifiedOn: pulumi.decodeOptional(
        map['commentModifiedOn'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      data: pulumi.decodeNullableObject(map['data'], GetDnsRecordData.fromMap),
      dnsRecordId: pulumi.decodeOptional(
        map['dnsRecordId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetDnsRecordFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeShadowMetadata: pulumi.decodeOptional(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      meta: pulumi.decodeNullableObject(map['meta'], GetDnsRecordMeta.fromMap),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      privateRouting: pulumi.decodeOptional(
        map['privateRouting'],
        pulumi.decodeBool,
      ),
      proxiable: pulumi.decodeOptional(map['proxiable'], pulumi.decodeBool),
      proxied: pulumi.decodeOptional(map['proxied'], pulumi.decodeBool),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        GetDnsRecordSettings.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagsModifiedOn: pulumi.decodeOptional(
        map['tagsModifiedOn'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeNumber),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
