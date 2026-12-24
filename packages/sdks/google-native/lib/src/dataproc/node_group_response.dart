// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_config_response.dart';

/// Dataproc Node Group. The Dataproc NodeGroup resource is not related to the Dataproc NodeGroupAffinity resource.
class const NodeGroupResponse({
  /// Optional. Node group labels. Label keys must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty. If specified, they must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). The node group must have no more than 32 labelsn.
  required final pulumi.Input<Map<String, String>> labels,

  /// The Node group resource name (https://aip.dev/122).
  required final pulumi.Input<String> name,

  /// Optional. The node group instance group configuration.
  required final pulumi.Input<InstanceGroupConfigResponse> nodeGroupConfig,

  /// Node group roles.
  required final pulumi.Input<List<String>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': labels,
      'name': name,
      'nodeGroupConfig':
          pulumi.Input.mapInputValue<
            InstanceGroupConfigResponse,
            Map<String, dynamic>
          >(nodeGroupConfig, (value) => value.toMap()),
      'roles': roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeGroupConfig: pulumi.decodeObjectInput(
        map['nodeGroupConfig'],
        InstanceGroupConfigResponse.fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
