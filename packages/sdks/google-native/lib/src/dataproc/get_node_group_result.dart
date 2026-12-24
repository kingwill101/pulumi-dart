// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_config_response.dart';

/// Result data returned by getNodeGroup.
class const GetNodeGroupResult({
  /// Optional. Node group labels. Label keys must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty. If specified, they must consist of from 1 to 63 characters and conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). The node group must have no more than 32 labelsn.
  final Map<String, String>? labels,

  /// The Node group resource name (https://aip.dev/122).
  final String? name,

  /// Optional. The node group instance group configuration.
  final InstanceGroupConfigResponse? nodeGroupConfig,

  /// Node group roles.
  final List<String>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'name': ?name,
      'nodeGroupConfig': ?nodeGroupConfig?.toMap(),
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeGroupConfig: pulumi.decodeNullableObject(
        map['nodeGroupConfig'],
        InstanceGroupConfigResponse.fromMap,
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
