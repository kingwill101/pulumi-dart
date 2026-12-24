// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_config.dart';
import 'node_group_roles_item.dart';

/// Dataproc Node Group. The Dataproc NodeGroup resource is not related to the Dataproc NodeGroupAffinity resource.
class const NodeGroup({
  /// Optional. Node group labels. Label keys must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty. If specified, they must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). The node group must have no more than 32 labelsn.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The Node group resource name (https://aip.dev/122).
  final pulumi.Input<String?>? name,

  /// Optional. The node group instance group configuration.
  final pulumi.Input<InstanceGroupConfig?>? nodeGroupConfig,

  /// Node group roles.
  required final pulumi.Input<List<NodeGroupRolesItem>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'name': ?name,
      'nodeGroupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupConfig,
            Map<String, dynamic>
          >(nodeGroupConfig, (value) => value.toMap()),
      'roles':
          pulumi.Input.mapInputValue<List<NodeGroupRolesItem>, List<String>>(
            roles,
            (value) => pulumi.Input.encodeList<NodeGroupRolesItem, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeGroupConfig: pulumi.decodeOptionalObjectInput(
        map['nodeGroupConfig'],
        InstanceGroupConfig.fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeEnumList(value, NodeGroupRolesItem.fromValue),
      ),
    );
  }
}
