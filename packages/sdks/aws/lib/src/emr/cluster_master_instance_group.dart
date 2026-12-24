// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_instance_group_ebs_config.dart';

class const ClusterMasterInstanceGroup({
  /// Bid price for each EC2 instance in the instance group, expressed in USD. By setting this attribute, the instance group is being declared as a Spot Instance, and will implicitly create a Spot request. Leave this blank to use On-Demand Instances.
  final pulumi.Input<String?>? bidPrice,

  /// Configuration block(s) for EBS volumes attached to each instance in the instance group. Detailed below.
  final pulumi.Input<List<ClusterMasterInstanceGroupEbsConfig>?>? ebsConfigs,

  /// Master node type Instance Group ID, if using Instance Group for this node type.
  final pulumi.Input<String?>? id,

  /// Target number of instances for the instance group. Must be 1 or 3. Defaults to 1. Launching with multiple master nodes is only supported in EMR version 5.23.0+, and requires this resource's `coreInstanceGroup` to be configured. Public (Internet accessible) instances must be created in VPC subnets that have map public IP on launch enabled. Termination protection is automatically enabled when launched with multiple master nodes and this provider must have the `terminationProtection = false` configuration applied before destroying this resource.
  final pulumi.Input<int?>? instanceCount,

  /// EC2 instance type for all instances in the instance group.
  required final pulumi.Input<String> instanceType,

  /// Friendly name given to the instance group.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bidPrice': ?bidPrice,
      'ebsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterInstanceGroupEbsConfig>,
            List<Map<String, dynamic>>
          >(
            ebsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceGroupEbsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'instanceCount': ?instanceCount,
      'instanceType': instanceType,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bidPrice: pulumi.decodeOptionalInput(
        map['bidPrice'],
        pulumi.decodeString,
      ),
      ebsConfigs: pulumi.decodeOptionalInput(
        map['ebsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterInstanceGroupEbsConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
