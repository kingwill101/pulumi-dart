// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_sub_network.dart';

/// The originating network source in Google Cloud.
class const VpcNetworkSource({
  /// Sub-segment ranges of a VPC network.
  final pulumi.Input<VpcSubNetwork?>? vpcSubnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcSubnetwork':
          ?pulumi.Input.mapOptionalInputValue<
            VpcSubNetwork,
            Map<String, dynamic>
          >(vpcSubnetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcSubnetwork: pulumi.decodeOptionalObjectInput(
        map['vpcSubnetwork'],
        VpcSubNetwork.fromMap,
      ),
    );
  }
}
