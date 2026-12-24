// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_algorithm.dart';
import 'load_balancer_target.dart';

/// {@template pulumi_index_load_balancer_load_balancer_args_doc}
/// The set of arguments for LoadBalancer.
/// {@endtemplate}
/// {@macro pulumi_index_load_balancer_load_balancer_args_doc}
class const LoadBalancerArgs({
  /// Configuration of the algorithm the Load Balancer use.
  final pulumi.Input<LoadBalancerAlgorithm?>? algorithm,

  /// Enable or disable delete protection. See "Delete Protection" in the Provider Docs for details.
  final pulumi.Input<bool?>? deleteProtection,

  /// ID of the Primary IPv4 for the Load Balancer.
  final pulumi.Input<int?>? ipv4Id,

  /// ID of the Primary IPv6 for the Load Balancer.
  final pulumi.Input<int?>? ipv6Id,

  /// User-defined labels (key-value pairs) should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Type of the Load Balancer.
  required final pulumi.Input<String> loadBalancerType,

  /// The location name of the Load Balancer. Require when no networkZone is set. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final pulumi.Input<String?>? location,

  /// Name of the Load Balancer.
  final pulumi.Input<String?>? name,

  /// The Network Zone of the Load Balancer. Require when no location is set.
  final pulumi.Input<String?>? networkZone,
  final pulumi.Input<List<LoadBalancerTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerAlgorithm,
            Map<String, dynamic>
          >(algorithm, (value) => value.toMap()),
      'deleteProtection': ?deleteProtection,
      'ipv4Id': ?ipv4Id,
      'ipv6Id': ?ipv6Id,
      'labels': ?labels,
      'loadBalancerType': loadBalancerType,
      'location': ?location,
      'name': ?name,
      'networkZone': ?networkZone,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalObjectInput(
        map['algorithm'],
        LoadBalancerAlgorithm.fromMap,
      ),
      deleteProtection: pulumi.decodeOptionalInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      ipv4Id: pulumi.decodeOptionalInput(map['ipv4Id'], pulumi.decodeInt),
      ipv6Id: pulumi.decodeOptionalInput(map['ipv6Id'], pulumi.decodeInt),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkZone: pulumi.decodeOptionalInput(
        map['networkZone'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, LoadBalancerTarget.fromMap),
      ),
    );
  }
}
