// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dns_authorization_dns_resource_record.dart';

/// Result data returned by getDnsAuthorization.
class const GetDnsAuthorizationResult({
  final String? deletionPolicy,
  final String? description,
  final List<GetDnsAuthorizationDnsResourceRecord>? dnsResourceRecords,
  final String? domain,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dnsResourceRecords': ?switch (dnsResourceRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDnsAuthorizationDnsResourceRecord,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'domain': ?domain,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsResourceRecords: pulumi.decodeOptional(
        map['dnsResourceRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDnsAuthorizationDnsResourceRecord.fromMap,
        ),
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
