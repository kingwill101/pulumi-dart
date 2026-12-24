// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_resource_record_response.dart';

/// Result data returned by getDnsAuthorization.
class const GetDnsAuthorizationResult({
  /// The creation timestamp of a DnsAuthorization.
  final String? createTime,

  /// One or more paragraphs of text description of a DnsAuthorization.
  final String? description,

  /// DNS Resource Record that needs to be added to DNS configuration.
  final DnsResourceRecordResponse? dnsResourceRecord,

  /// Immutable. A domain that is being authorized. A DnsAuthorization resource covers a single domain and its wildcard, e.g. authorization for `example.com` can be used to issue certificates for `example.com` and `*.example.com`.
  final String? domain,

  /// Set of labels associated with a DnsAuthorization.
  final Map<String, String>? labels,

  /// A user-defined name of the dns authorization. DnsAuthorization names must be unique globally and match pattern `projects/*/locations/*/dnsAuthorizations/*`.
  final String? name,

  /// The last update timestamp of a DnsAuthorization.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'dnsResourceRecord': ?dnsResourceRecord?.toMap(),
      'domain': ?domain,
      'labels': ?labels,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsResourceRecord: pulumi.decodeNullableObject(
        map['dnsResourceRecord'],
        DnsResourceRecordResponse.fromMap,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
