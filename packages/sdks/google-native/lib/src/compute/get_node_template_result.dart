// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response.dart';
import 'local_disk_response.dart';
import 'node_template_node_type_flexibility_response.dart';
import 'server_binding_response.dart';

/// Result data returned by getNodeTemplate.
class const GetNodeTemplateResult({
  final List<AcceleratorConfigResponse>? accelerators,

  /// CPU overcommit.
  final String? cpuOvercommitType,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,
  final List<LocalDiskResponse>? disks,

  /// The type of the resource. Always compute#nodeTemplate for node templates.
  final String? kind,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Labels to use for node affinity, which will be used in instance scheduling.
  final Map<String, String>? nodeAffinityLabels,

  /// The node type to use for nodes group that are created from this template.
  final String? nodeType,

  /// Do not use. Instead, use the node_type property.
  final NodeTemplateNodeTypeFlexibilityResponse? nodeTypeFlexibility,

  /// The name of the region where the node template resides, such as us-central1.
  final String? region,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Sets the binding properties for the physical server. Valid values include: - *[Default]* RESTART_NODE_ON_ANY_SERVER: Restarts VMs on any available physical server - RESTART_NODE_ON_MINIMAL_SERVER: Restarts VMs on the same physical server whenever possible See Sole-tenant node options for more information.
  final ServerBindingResponse? serverBinding,

  /// The status of the node template. One of the following values: CREATING, READY, and DELETING.
  final String? status,

  /// An optional, human-readable explanation of the status.
  final String? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators': ?switch (accelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AcceleratorConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cpuOvercommitType': ?cpuOvercommitType,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LocalDiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'name': ?name,
      'nodeAffinityLabels': ?nodeAffinityLabels,
      'nodeType': ?nodeType,
      'nodeTypeFlexibility': ?nodeTypeFlexibility?.toMap(),
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'serverBinding': ?serverBinding?.toMap(),
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptional(
        map['accelerators'],
        (value) =>
            pulumi.decodeObjectList(value, AcceleratorConfigResponse.fromMap),
      ),
      cpuOvercommitType: pulumi.decodeOptional(
        map['cpuOvercommitType'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, LocalDiskResponse.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeAffinityLabels: pulumi.decodeOptional(
        map['nodeAffinityLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodeType: pulumi.decodeOptional(map['nodeType'], pulumi.decodeString),
      nodeTypeFlexibility: pulumi.decodeNullableObject(
        map['nodeTypeFlexibility'],
        NodeTemplateNodeTypeFlexibilityResponse.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      serverBinding: pulumi.decodeNullableObject(
        map['serverBinding'],
        ServerBindingResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
