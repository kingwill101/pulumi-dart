// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_algorithm.dart';
import 'get_load_balancer_service.dart';
import 'get_load_balancer_target.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  /// (Optional) Configuration of the algorithm the Load Balancer use.
  final List<GetLoadBalancerAlgorithm>? algorithms,

  /// (bool) Whether delete protection is enabled.
  final bool? deleteProtection,

  /// (int) Unique ID of the Load Balancer.
  final int? id,

  /// (string) IPv4 Address of the Load Balancer.
  final String? ipv4,

  /// (Optional, string) ID of the Primary IPv4 of the Load Balancer.
  final int? ipv4Id,

  /// (string) IPv4 Address of the Load Balancer.
  final String? ipv6,

  /// (Optional, string) ID of the Primary IPv6 of the Load Balancer.
  final int? ipv6Id,

  /// (map) User-defined labels (key-value pairs) .
  final Map<String, String>? labels,

  /// (string) Name of the Type of the Load Balancer.
  final String? loadBalancerType,

  /// (string) Name of the location the Load Balancer is in. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final String? location,

  /// (string) Name of the Load Balancer.
  final String? name,

  /// (int) ID of the first private network that this Load Balancer is connected to.
  final int? networkId,

  /// (string) IP of the Load Balancer in the first private network that it is connected to.
  final String? networkIp,
  final String? networkZone,

  /// (list) List of services a Load Balancer provides.
  final List<GetLoadBalancerService>? services,

  /// (list) List of targets of the Load Balancer.
  final List<GetLoadBalancerTarget>? targets,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithms': ?switch (algorithms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerAlgorithm,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deleteProtection': ?deleteProtection,
      'id': ?id,
      'ipv4': ?ipv4,
      'ipv4Id': ?ipv4Id,
      'ipv6': ?ipv6,
      'ipv6Id': ?ipv6Id,
      'labels': ?labels,
      'loadBalancerType': ?loadBalancerType,
      'location': ?location,
      'name': ?name,
      'networkId': ?networkId,
      'networkIp': ?networkIp,
      'networkZone': ?networkZone,
      'services': ?switch (services) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLoadBalancerService, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'targets': ?switch (targets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLoadBalancerTarget, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithms: pulumi.decodeOptional(
        map['algorithms'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerAlgorithm.fromMap),
      ),
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      ipv4: pulumi.decodeOptional(map['ipv4'], pulumi.decodeString),
      ipv4Id: pulumi.decodeOptional(map['ipv4Id'], pulumi.decodeInt),
      ipv6: pulumi.decodeOptional(map['ipv6'], pulumi.decodeString),
      ipv6Id: pulumi.decodeOptional(map['ipv6Id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancerType: pulumi.decodeOptional(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptional(map['networkId'], pulumi.decodeInt),
      networkIp: pulumi.decodeOptional(map['networkIp'], pulumi.decodeString),
      networkZone: pulumi.decodeOptional(
        map['networkZone'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptional(
        map['services'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerService.fromMap),
      ),
      targets: pulumi.decodeOptional(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerTarget.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
