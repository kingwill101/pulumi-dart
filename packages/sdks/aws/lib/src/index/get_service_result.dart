// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  final String? dnsName,
  final String? id,
  final String? partition,
  final String? region,
  final String? reverseDnsName,
  final String? reverseDnsPrefix,
  final String? serviceId,

  /// Whether the service is supported in the region's partition. New services may not be listed immediately as supported.
  final bool? supported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'id': ?id,
      'partition': ?partition,
      'region': ?region,
      'reverseDnsName': ?reverseDnsName,
      'reverseDnsPrefix': ?reverseDnsPrefix,
      'serviceId': ?serviceId,
      'supported': ?supported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      partition: pulumi.decodeOptional(map['partition'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reverseDnsName: pulumi.decodeOptional(
        map['reverseDnsName'],
        pulumi.decodeString,
      ),
      reverseDnsPrefix: pulumi.decodeOptional(
        map['reverseDnsPrefix'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      supported: pulumi.decodeOptional(map['supported'], pulumi.decodeBool),
    );
  }
}
