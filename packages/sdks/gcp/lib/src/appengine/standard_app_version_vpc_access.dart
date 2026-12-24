// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_app_version_vpc_access_network_interface.dart';

class const StandardAppVersionVpcAccess({
  /// (Optional, Beta, Deprecated)
  /// The egress setting for the VPC Access, controlling what traffic is diverted through it.
  ///
  /// &gt; **Warning:** `egressSetting` is deprecated and will be removed in a future major release. Use `vpcEgress` instead.
  final pulumi.Input<String?>? egressSetting,

  /// List of network interfaces for the VPC Access. Currently only a single network interface is supported.
  /// Structure is documented below.
  final pulumi.Input<List<StandardAppVersionVpcAccessNetworkInterface>?>?
  networkInterfaces,

  /// The traffic egress setting for the VPC network interface, controlling what traffic is diverted through it.
  /// Possible values are: `ALL_TRAFFIC`, `PRIVATE_IP_RANGES`.
  final pulumi.Input<String?>? vpcEgress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressSetting': ?egressSetting,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardAppVersionVpcAccessNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  StandardAppVersionVpcAccessNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcEgress': ?vpcEgress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressSetting: pulumi.decodeOptionalInput(
        map['egressSetting'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          StandardAppVersionVpcAccessNetworkInterface.fromMap,
        ),
      ),
      vpcEgress: pulumi.decodeOptionalInput(
        map['vpcEgress'],
        pulumi.decodeString,
      ),
    );
  }
}
