// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_floating_ips_floating_ip.dart';

/// Result data returned by getFloatingIps.
class const GetFloatingIpsResult({
  final List<GetFloatingIpsFloatingIp>? floatingIps,

  /// The ID of this resource.
  final String? id,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatingIps': ?switch (floatingIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFloatingIpsFloatingIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      floatingIps: pulumi.decodeOptional(
        map['floatingIps'],
        (value) =>
            pulumi.decodeObjectList(value, GetFloatingIpsFloatingIp.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
