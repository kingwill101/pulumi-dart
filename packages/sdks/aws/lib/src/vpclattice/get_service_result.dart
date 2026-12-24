// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_dns_entry.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// ARN of the service.
  final String? arn,

  /// Type of IAM policy. Either `NONE` or `AWS_IAM`.
  final String? authType,

  /// ARN of the certificate.
  final String? certificateArn,

  /// Custom domain name of the service.
  final String? customDomainName,

  /// List of objects with DNS names.
  final List<GetServiceDnsEntry>? dnsEntries,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Amount of time, in seconds, that a connection can remain idle (no data sent) before VPC Lattice closes it.
  final int? idleTimeoutSeconds,
  final String? name,
  final String? region,
  final String? serviceIdentifier,

  /// Status of the service.
  final String? status,

  /// List of tags associated with the service.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authType': ?authType,
      'certificateArn': ?certificateArn,
      'customDomainName': ?customDomainName,
      'dnsEntries': ?switch (dnsEntries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceDnsEntry, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'idleTimeoutSeconds': ?idleTimeoutSeconds,
      'name': ?name,
      'region': ?region,
      'serviceIdentifier': ?serviceIdentifier,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptional(map['authType'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      customDomainName: pulumi.decodeOptional(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      dnsEntries: pulumi.decodeOptional(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(value, GetServiceDnsEntry.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutSeconds: pulumi.decodeOptional(
        map['idleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptional(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
