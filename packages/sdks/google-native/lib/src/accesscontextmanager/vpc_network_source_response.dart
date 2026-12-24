// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_sub_network_response.dart';

/// The originating network source in Google Cloud.
class const VpcNetworkSourceResponse({
  /// Sub-segment ranges of a VPC network.
  required final pulumi.Input<VpcSubNetworkResponse> vpcSubnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcSubnetwork':
          pulumi.Input.mapInputValue<
            VpcSubNetworkResponse,
            Map<String, dynamic>
          >(vpcSubnetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcSubnetwork: pulumi.decodeObjectInput(
        map['vpcSubnetwork'],
        VpcSubNetworkResponse.fromMap,
      ),
    );
  }
}
