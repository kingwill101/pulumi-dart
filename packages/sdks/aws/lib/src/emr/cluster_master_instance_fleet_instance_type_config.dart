// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_instance_fleet_instance_type_config_configuration.dart';
import 'cluster_master_instance_fleet_instance_type_config_ebs_config.dart';

class const ClusterMasterInstanceFleetInstanceTypeConfig({
  /// Bid price for each EC2 Spot instance type as defined by `instanceType`. Expressed in USD. If neither `bidPrice` nor `bidPriceAsPercentageOfOnDemandPrice` is provided, `bidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
  final pulumi.Input<String?>? bidPrice,

  /// Bid price, as a percentage of On-Demand price, for each EC2 Spot instance as defined by `instanceType`. Expressed as a number (for example, 20 specifies 20%). If neither `bidPrice` nor `bidPriceAsPercentageOfOnDemandPrice` is provided, `bidPriceAsPercentageOfOnDemandPrice` defaults to 100%.
  final pulumi.Input<double?>? bidPriceAsPercentageOfOnDemandPrice,

  /// Configuration classification that applies when provisioning cluster instances, which can include configurations for applications and software that run on the cluster. List of `configuration` blocks.
  final pulumi.Input<
    List<ClusterMasterInstanceFleetInstanceTypeConfigConfiguration>?
  >?
  configurations,

  /// Configuration block(s) for EBS volumes attached to each instance in the instance group. Detailed below.
  final pulumi.Input<
    List<ClusterMasterInstanceFleetInstanceTypeConfigEbsConfig>?
  >?
  ebsConfigs,

  /// EC2 instance type, such as m4.xlarge.
  required final pulumi.Input<String> instanceType,

  /// Number of units that a provisioned instance of this type provides toward fulfilling the target capacities defined in `aws.emr.InstanceFleet`.
  final pulumi.Input<int?>? weightedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bidPrice': ?bidPrice,
      'bidPriceAsPercentageOfOnDemandPrice':
          ?bidPriceAsPercentageOfOnDemandPrice,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterInstanceFleetInstanceTypeConfigConfiguration>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceFleetInstanceTypeConfigConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ebsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterInstanceFleetInstanceTypeConfigEbsConfig>,
            List<Map<String, dynamic>>
          >(
            ebsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterInstanceFleetInstanceTypeConfigEbsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'weightedCapacity': ?weightedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bidPrice: pulumi.decodeOptionalInput(
        map['bidPrice'],
        pulumi.decodeString,
      ),
      bidPriceAsPercentageOfOnDemandPrice: pulumi.decodeOptionalInput(
        map['bidPriceAsPercentageOfOnDemandPrice'],
        pulumi.decodeNumber,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterInstanceFleetInstanceTypeConfigConfiguration.fromMap,
        ),
      ),
      ebsConfigs: pulumi.decodeOptionalInput(
        map['ebsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterInstanceFleetInstanceTypeConfigEbsConfig.fromMap,
        ),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      weightedCapacity: pulumi.decodeOptionalInput(
        map['weightedCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
