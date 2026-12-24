// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_primary_ips_primary_ip.dart';

/// Result data returned by getPrimaryIps.
class const GetPrimaryIpsResult({
  /// The ID of this resource.
  final String? id,
  final List<GetPrimaryIpsPrimaryIp>? primaryIps,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'primaryIps': ?switch (primaryIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrimaryIpsPrimaryIp, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      primaryIps: pulumi.decodeOptional(
        map['primaryIps'],
        (value) =>
            pulumi.decodeObjectList(value, GetPrimaryIpsPrimaryIp.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
