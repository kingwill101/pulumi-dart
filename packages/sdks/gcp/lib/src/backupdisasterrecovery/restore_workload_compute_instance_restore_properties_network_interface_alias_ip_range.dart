// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAliasIpRange({
  /// (Optional)
  final pulumi.Input<String?>? ipCidrRange,

  /// (Optional)
  final pulumi.Input<String?>? subnetworkRangeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCidrRange': ?ipCidrRange,
      'subnetworkRangeName': ?subnetworkRangeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      subnetworkRangeName: pulumi.decodeOptionalInput(
        map['subnetworkRangeName'],
        pulumi.decodeString,
      ),
    );
  }
}
