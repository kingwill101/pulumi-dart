// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancers_load_balancer_algorithm.dart';
import 'get_load_balancers_load_balancer_service.dart';
import 'get_load_balancers_load_balancer_target.dart';

class const GetLoadBalancersLoadBalancer({
  required final pulumi.Input<List<GetLoadBalancersLoadBalancerAlgorithm>>
  algorithms,
  required final pulumi.Input<bool> deleteProtection,
  required final pulumi.Input<int> id,
  required final pulumi.Input<String> ipv4,
  required final pulumi.Input<int> ipv4Id,
  required final pulumi.Input<String> ipv6,
  required final pulumi.Input<int> ipv6Id,
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<String> loadBalancerType,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? name,
  required final pulumi.Input<int> networkId,
  required final pulumi.Input<String> networkIp,
  required final pulumi.Input<String> networkZone,
  required final pulumi.Input<List<GetLoadBalancersLoadBalancerService>>
  services,
  required final pulumi.Input<List<GetLoadBalancersLoadBalancerTarget>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithms':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerAlgorithm>,
            List<Map<String, dynamic>>
          >(
            algorithms,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerAlgorithm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deleteProtection': deleteProtection,
      'id': id,
      'ipv4': ipv4,
      'ipv4Id': ipv4Id,
      'ipv6': ipv6,
      'ipv6Id': ipv6Id,
      'labels': labels,
      'loadBalancerType': loadBalancerType,
      'location': location,
      'name': ?name,
      'networkId': networkId,
      'networkIp': networkIp,
      'networkZone': networkZone,
      'services':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerService>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targets':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancersLoadBalancerTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancersLoadBalancerTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithms: pulumi.decodeInput(
        map['algorithms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancerAlgorithm.fromMap,
        ),
      ),
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipv4: pulumi.decodeInput(map['ipv4'], pulumi.decodeString),
      ipv4Id: pulumi.decodeInput(map['ipv4Id'], pulumi.decodeInt),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeString),
      ipv6Id: pulumi.decodeInput(map['ipv6Id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeInt),
      networkIp: pulumi.decodeInput(map['networkIp'], pulumi.decodeString),
      networkZone: pulumi.decodeInput(map['networkZone'], pulumi.decodeString),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancerService.fromMap,
        ),
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancersLoadBalancerTarget.fromMap,
        ),
      ),
    );
  }
}
