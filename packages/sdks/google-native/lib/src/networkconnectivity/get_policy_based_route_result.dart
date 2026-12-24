// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_response.dart';
import 'interconnect_attachment_response.dart';
import 'virtual_machine_response.dart';
import 'warnings_response.dart';

/// Result data returned by getPolicyBasedRoute.
class const GetPolicyBasedRouteResult({
  /// Time when the policy-based route was created.
  final String? createTime,

  /// Optional. An optional description of this resource. Provide this field when you create the resource.
  final String? description,

  /// The filter to match L4 traffic.
  final FilterResponse? filter,

  /// Optional. The interconnect attachments that this policy-based route applies to.
  final InterconnectAttachmentResponse? interconnectAttachment,

  /// Type of this resource. Always networkconnectivity#policyBasedRoute for policy-based Route resources.
  final String? kind,

  /// User-defined labels.
  final Map<String, String>? labels,

  /// Immutable. A unique name of the resource in the form of `projects/{project_number}/locations/global/PolicyBasedRoutes/{policy_based_route_id}`
  final String? name,

  /// Fully-qualified URL of the network that this route applies to, for example: projects/my-project/global/networks/my-network.
  final String? network,

  /// Optional. The IP address of a global-access-enabled L4 ILB that is the next hop for matching packets. For this version, only nextHopIlbIp is supported.
  final String? nextHopIlbIp,

  /// Optional. Other routes that will be referenced to determine the next hop of the packet.
  final String? nextHopOtherRoutes,

  /// Optional. The priority of this policy-based route. Priority is used to break ties in cases where there are more than one matching policy-based routes found. In cases where multiple policy-based routes are matched, the one with the lowest-numbered priority value wins. The default value is 1000. The priority value must be from 1 to 65535, inclusive.
  final int? priority,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// Time when the policy-based route was updated.
  final String? updateTime,

  /// Optional. VM instances to which this policy-based route applies to.
  final VirtualMachineResponse? virtualMachine,

  /// If potential misconfigurations are detected for this route, this field will be populated with warning messages.
  final List<WarningsResponse>? warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'interconnectAttachment': ?interconnectAttachment?.toMap(),
      'kind': ?kind,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'nextHopIlbIp': ?nextHopIlbIp,
      'nextHopOtherRoutes': ?nextHopOtherRoutes,
      'priority': ?priority,
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
      'virtualMachine': ?virtualMachine?.toMap(),
      'warnings': ?switch (warnings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<WarningsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        FilterResponse.fromMap,
      ),
      interconnectAttachment: pulumi.decodeNullableObject(
        map['interconnectAttachment'],
        InterconnectAttachmentResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      nextHopIlbIp: pulumi.decodeOptional(
        map['nextHopIlbIp'],
        pulumi.decodeString,
      ),
      nextHopOtherRoutes: pulumi.decodeOptional(
        map['nextHopOtherRoutes'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      virtualMachine: pulumi.decodeNullableObject(
        map['virtualMachine'],
        VirtualMachineResponse.fromMap,
      ),
      warnings: pulumi.decodeOptional(
        map['warnings'],
        (value) => pulumi.decodeObjectList(value, WarningsResponse.fromMap),
      ),
    );
  }
}
