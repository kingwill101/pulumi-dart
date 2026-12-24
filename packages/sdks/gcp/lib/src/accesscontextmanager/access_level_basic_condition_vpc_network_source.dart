// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_level_basic_condition_vpc_network_source_vpc_subnetwork.dart';

class const AccessLevelBasicConditionVpcNetworkSource({
  /// Sub networks within a VPC network.
  /// Structure is documented below.
  final pulumi.Input<AccessLevelBasicConditionVpcNetworkSourceVpcSubnetwork?>?
  vpcSubnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcSubnetwork':
          ?pulumi.Input.mapOptionalInputValue<
            AccessLevelBasicConditionVpcNetworkSourceVpcSubnetwork,
            Map<String, dynamic>
          >(vpcSubnetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcSubnetwork: pulumi.decodeOptionalObjectInput(
        map['vpcSubnetwork'],
        AccessLevelBasicConditionVpcNetworkSourceVpcSubnetwork.fromMap,
      ),
    );
  }
}
