// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_records_result_data.dart';
import 'get_dns_records_result_settings.dart';

class const GetDnsRecordsResult({
  /// Comments or notes about the DNS record. This field has no effect on DNS responses.
  required final pulumi.Input<String> comment,

  /// When the record comment was last modified. Omitted if there is no comment.
  required final pulumi.Input<String> commentModifiedOn,

  /// A valid IPv4 address.
  required final pulumi.Input<String> content,

  /// When the record was created.
  required final pulumi.Input<String> createdOn,

  /// Components of a CAA record.
  required final pulumi.Input<GetDnsRecordsResultData> data,

  /// Identifier.
  required final pulumi.Input<String> id,

  /// Extra Cloudflare-specific information about the record.
  required final pulumi.Input<String> meta,

  /// When the record was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Complete DNS record name, including the zone name, in Punycode.
  required final pulumi.Input<String> name,

  /// Required for MX and URI records; ignored for other record types (but may still be returned by the API). Records with lower priorities are preferred. This field is to be deprecated in favor of the priority field within the data map.
  required final pulumi.Input<double> priority,

  /// Enables private network routing to the origin.
  required final pulumi.Input<bool> privateRouting,

  /// Whether the record can be proxied by Cloudflare or not.
  required final pulumi.Input<bool> proxiable,

  /// Whether the record is receiving the performance and security benefits of Cloudflare.
  required final pulumi.Input<bool> proxied,

  /// Settings for the DNS record.
  required final pulumi.Input<GetDnsRecordsResultSettings> settings,

  /// Custom tags for the DNS record. This field has no effect on DNS responses.
  required final pulumi.Input<List<String>> tags,

  /// When the record tags were last modified. Omitted if there are no tags.
  required final pulumi.Input<String> tagsModifiedOn,

  /// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means 'automatic'. Value must be between 60 and 86400, with the minimum reduced to 30 for Enterprise zones.
  required final pulumi.Input<double> ttl,

  /// Record type.
  /// Available values: "A", "AAAA", "CNAME", "MX", "NS", "OPENPGPKEY", "PTR", "TXT", "CAA", "CERT", "DNSKEY", "DS", "HTTPS", "LOC", "NAPTR", "SMIMEA", "SRV", "SSHFP", "SVCB", "TLSA", "URI".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'commentModifiedOn': commentModifiedOn,
      'content': content,
      'createdOn': createdOn,
      'data':
          pulumi.Input.mapInputValue<
            GetDnsRecordsResultData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'id': id,
      'meta': meta,
      'modifiedOn': modifiedOn,
      'name': name,
      'priority': priority,
      'privateRouting': privateRouting,
      'proxiable': proxiable,
      'proxied': proxied,
      'settings':
          pulumi.Input.mapInputValue<
            GetDnsRecordsResultSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': tags,
      'tagsModifiedOn': tagsModifiedOn,
      'ttl': ttl,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      commentModifiedOn: pulumi.decodeInput(
        map['commentModifiedOn'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      data: pulumi.decodeObjectInput(
        map['data'],
        GetDnsRecordsResultData.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeInput(map['meta'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      privateRouting: pulumi.decodeInput(
        map['privateRouting'],
        pulumi.decodeBool,
      ),
      proxiable: pulumi.decodeInput(map['proxiable'], pulumi.decodeBool),
      proxied: pulumi.decodeInput(map['proxied'], pulumi.decodeBool),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        GetDnsRecordsResultSettings.fromMap,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagsModifiedOn: pulumi.decodeInput(
        map['tagsModifiedOn'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
