// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VNet properties for managed integration runtime.
class const IntegrationRuntimeVNetPropertiesResponse({
  /// Resource IDs of the public IP addresses that this integration runtime will use.
  final pulumi.Input<List<String>?>? publicIPs,

  /// The name of the subnet this integration runtime will join.
  final pulumi.Input<String?>? subnet,

  /// The ID of subnet, to which this Azure-SSIS integration runtime will be joined.
  final pulumi.Input<String?>? subnetId,

  /// The ID of the VNet that this integration runtime will join.
  final pulumi.Input<String?>? vNetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIPs': ?publicIPs,
      'subnet': ?subnet,
      'subnetId': ?subnetId,
      'vNetId': ?vNetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIPs: pulumi.decodeOptionalInput(
        map['publicIPs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vNetId: pulumi.decodeOptionalInput(map['vNetId'], pulumi.decodeString),
    );
  }
}
