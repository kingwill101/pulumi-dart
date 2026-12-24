// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_record_data.dart';
import 'dns_record_settings.dart';

/// Input properties used for looking up and filtering DnsRecord resources.
class const DnsRecordState({
  /// Comments or notes about the DNS record. This field has no effect on DNS responses.
  final pulumi.Input<String?>? comment,

  /// When the record comment was last modified. Omitted if there is no comment.
  final pulumi.Input<String?>? commentModifiedOn,

  /// A valid IPv4 address.
  final pulumi.Input<String?>? content,

  /// When the record was created.
  final pulumi.Input<String?>? createdOn,

  /// For `type: CAA`: Components of a CAA record.
  final pulumi.Input<DnsRecordData?>? data,

  /// Whether to include shadow metadata in the `meta` field of each record in the response. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  final pulumi.Input<bool?>? includeShadowMetadata,

  /// Extra Cloudflare-specific information about the record.
  final pulumi.Input<String?>? meta,

  /// When the record was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// DNS record name (or @ for the zone apex) in Punycode.
  final pulumi.Input<String?>? name,

  /// Required for MX, SRV and URI records; unused by other record types. Records with lower priorities are preferred.
  final pulumi.Input<double?>? priority,

  /// For `type: A` or `type: AAAA`: Enables private network routing to the origin.
  final pulumi.Input<bool?>? privateRouting,

  /// Whether the record can be proxied by Cloudflare or not.
  final pulumi.Input<bool?>? proxiable,

  /// Whether the record is receiving the performance and security benefits of Cloudflare.
  final pulumi.Input<bool?>? proxied,

  /// Settings for the DNS record.
  final pulumi.Input<DnsRecordSettings?>? settings,

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  final pulumi.Input<List<String>?>? tags,

  /// When the record tags were last modified. Omitted if there are no tags.
  final pulumi.Input<String?>? tagsModifiedOn,

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means 'automatic'. Value must be between 60 and 86400, with the minimum reduced to 30 for Enterprise zones.
  final pulumi.Input<double?>? ttl,

  /// Record type.
  /// Available values: "A", "AAAA", "CNAME", "MX", "NS", "OPENPGPKEY", "PTR", "TXT", "CAA", "CERT", "DNSKEY", "DS", "HTTPS", "LOC", "NAPTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "URI".
  final pulumi.Input<String?>? type,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'commentModifiedOn': ?commentModifiedOn,
      'content': ?content,
      'createdOn': ?createdOn,
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'includeShadowMetadata': ?includeShadowMetadata,
      'meta': ?meta,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'priority': ?priority,
      'privateRouting': ?privateRouting,
      'proxiable': ?proxiable,
      'proxied': ?proxied,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'tagsModifiedOn': ?tagsModifiedOn,
      'ttl': ?ttl,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      commentModifiedOn: pulumi.decodeOptionalInput(
        map['commentModifiedOn'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalObjectInput(
        map['data'],
        DnsRecordData.fromMap,
      ),
      includeShadowMetadata: pulumi.decodeOptionalInput(
        map['includeShadowMetadata'],
        pulumi.decodeBool,
      ),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      privateRouting: pulumi.decodeOptionalInput(
        map['privateRouting'],
        pulumi.decodeBool,
      ),
      proxiable: pulumi.decodeOptionalInput(
        map['proxiable'],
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
      tagsModifiedOn: pulumi.decodeOptionalInput(
        map['tagsModifiedOn'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
