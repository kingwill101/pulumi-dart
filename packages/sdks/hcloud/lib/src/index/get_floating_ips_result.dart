// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_floating_ips_floating_ip.dart';

/// Result data returned by getFloatingIps.
class GetFloatingIpsResult {
  final List<GetFloatingIpsFloatingIp>? floatingIps;
  /// The ID of this resource.
  final String? id;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector;

  /// Creates a new [GetFloatingIpsResult].
  /// [floatingIps] Optional.
  /// [id] The ID of this resource.
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  const GetFloatingIpsResult({
    this.floatingIps,
    this.id,
    this.withSelector,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatingIps': ?(() { final guardedValue = floatingIps; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetFloatingIpsFloatingIp, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'id': ?id,
      'withSelector': ?withSelector,
    };
  }

  factory GetFloatingIpsResult.fromMap(Map<String, dynamic> map) {
    return GetFloatingIpsResult(
      floatingIps: (() { final guardedValue = map['floatingIps']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetFloatingIpsFloatingIp>(guardedValue, (value) => GetFloatingIpsFloatingIp.fromMap((value as Map).cast<String, dynamic>())); })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
