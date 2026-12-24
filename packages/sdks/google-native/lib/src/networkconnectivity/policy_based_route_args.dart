// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter.dart';
import 'interconnect_attachment.dart';
import 'policy_based_route_next_hop_other_routes.dart';
import 'virtual_machine.dart';

/// {@template pulumi_networkconnectivity_v1_policy_based_route_args_doc}
/// The set of arguments for PolicyBasedRoute.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_policy_based_route_args_doc}
class const PolicyBasedRouteArgs({
  /// Optional. An optional description of this resource. Provide this field when you create the resource.
  final pulumi.Input<String?>? description,

  /// The filter to match L4 traffic.
  required final pulumi.Input<Filter> filter,

  /// Optional. The interconnect attachments that this policy-based route applies to.
  final pulumi.Input<InterconnectAttachment?>? interconnectAttachment,

  /// User-defined labels.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Immutable. A unique name of the resource in the form of `projects/{project_number}/locations/global/PolicyBasedRoutes/{policy_based_route_id}`
  final pulumi.Input<String?>? name,

  /// Fully-qualified URL of the network that this route applies to, for example: projects/my-project/global/networks/my-network.
  required final pulumi.Input<String> network,

  /// Optional. The IP address of a global-access-enabled L4 ILB that is the next hop for matching packets. For this version, only nextHopIlbIp is supported.
  final pulumi.Input<String?>? nextHopIlbIp,

  /// Optional. Other routes that will be referenced to determine the next hop of the packet.
  final pulumi.Input<PolicyBasedRouteNextHopOtherRoutes?>? nextHopOtherRoutes,

  /// Required. Unique id for the policy-based route to create.
  required final pulumi.Input<String> policyBasedRouteId,

  /// Optional. The priority of this policy-based route. Priority is used to break ties in cases where there are more than one matching policy-based routes found. In cases where multiple policy-based routes are matched, the one with the lowest-numbered priority value wins. The default value is 1000. The priority value must be from 1 to 65535, inclusive.
  final pulumi.Input<int?>? priority,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. VM instances to which this policy-based route applies to.
  final pulumi.Input<VirtualMachine?>? virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'filter': pulumi.Input.mapInputValue<Filter, Map<String, dynamic>>(
        filter,
        (value) => value.toMap(),
      ),
      'interconnectAttachment':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectAttachment,
            Map<String, dynamic>
          >(interconnectAttachment, (value) => value.toMap()),
      'labels': ?labels,
      'name': ?name,
      'network': network,
      'nextHopIlbIp': ?nextHopIlbIp,
      'nextHopOtherRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyBasedRouteNextHopOtherRoutes,
            String
          >(nextHopOtherRoutes, (value) => value.wireValue),
      'policyBasedRouteId': policyBasedRouteId,
      'priority': ?priority,
      'project': ?project,
      'requestId': ?requestId,
      'virtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachine,
            Map<String, dynamic>
          >(virtualMachine, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeObjectInput(map['filter'], Filter.fromMap),
      interconnectAttachment: pulumi.decodeOptionalObjectInput(
        map['interconnectAttachment'],
        InterconnectAttachment.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nextHopIlbIp: pulumi.decodeOptionalInput(
        map['nextHopIlbIp'],
        pulumi.decodeString,
      ),
      nextHopOtherRoutes: pulumi.decodeEnumOptionalInput(
        map['nextHopOtherRoutes'],
        PolicyBasedRouteNextHopOtherRoutes.fromValue,
      ),
      policyBasedRouteId: pulumi.decodeInput(
        map['policyBasedRouteId'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      virtualMachine: pulumi.decodeOptionalObjectInput(
        map['virtualMachine'],
        VirtualMachine.fromMap,
      ),
    );
  }
}
