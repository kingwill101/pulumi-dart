// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config.dart';
import 'local_disk.dart';
import 'node_template_cpu_overcommit_type.dart';
import 'node_template_node_type_flexibility.dart';
import 'server_binding.dart';

/// {@template pulumi_compute_alpha_node_template_args_doc}
/// The set of arguments for NodeTemplate.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_node_template_args_doc}
class const NodeTemplateArgs({
  final pulumi.Input<List<AcceleratorConfig>?>? accelerators,

  /// CPU overcommit.
  final pulumi.Input<NodeTemplateCpuOvercommitType?>? cpuOvercommitType,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<LocalDisk>?>? disks,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Labels to use for node affinity, which will be used in instance scheduling.
  final pulumi.Input<Map<String, String>?>? nodeAffinityLabels,

  /// The node type to use for nodes group that are created from this template.
  final pulumi.Input<String?>? nodeType,

  /// Do not use. Instead, use the node_type property.
  final pulumi.Input<NodeTemplateNodeTypeFlexibility?>? nodeTypeFlexibility,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Sets the binding properties for the physical server. Valid values include: - *[Default]* RESTART_NODE_ON_ANY_SERVER: Restarts VMs on any available physical server - RESTART_NODE_ON_MINIMAL_SERVER: Restarts VMs on the same physical server whenever possible See Sole-tenant node options for more information.
  final pulumi.Input<ServerBinding?>? serverBinding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcceleratorConfig>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpuOvercommitType':
          ?pulumi.Input.mapOptionalInputValue<
            NodeTemplateCpuOvercommitType,
            String
          >(cpuOvercommitType, (value) => value.wireValue),
      'description': ?description,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocalDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) => pulumi.Input.encodeList<LocalDisk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
      'nodeAffinityLabels': ?nodeAffinityLabels,
      'nodeType': ?nodeType,
      'nodeTypeFlexibility':
          ?pulumi.Input.mapOptionalInputValue<
            NodeTemplateNodeTypeFlexibility,
            Map<String, dynamic>
          >(nodeTypeFlexibility, (value) => value.toMap()),
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
      'serverBinding':
          ?pulumi.Input.mapOptionalInputValue<
            ServerBinding,
            Map<String, dynamic>
          >(serverBinding, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(value, AcceleratorConfig.fromMap),
      ),
      cpuOvercommitType: pulumi.decodeEnumOptionalInput(
        map['cpuOvercommitType'],
        NodeTemplateCpuOvercommitType.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, LocalDisk.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeAffinityLabels: pulumi.decodeOptionalInput(
        map['nodeAffinityLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      nodeTypeFlexibility: pulumi.decodeOptionalObjectInput(
        map['nodeTypeFlexibility'],
        NodeTemplateNodeTypeFlexibility.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      serverBinding: pulumi.decodeOptionalObjectInput(
        map['serverBinding'],
        ServerBinding.fromMap,
      ),
    );
  }
}
