// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisVnetIntegration({
  /// Static public IP addresses for the Azure-SSIS Integration Runtime. The size must be 2.
  final pulumi.Input<List<String>?>? publicIps,

  /// id of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
  ///
  /// &gt; **Note:** Only one of `subnetId` and `subnetName` can be specified. If `subnetName` is specified, `vnetId` must be provided.
  final pulumi.Input<String?>? subnetId,

  /// Name of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
  final pulumi.Input<String?>? subnetName,

  /// ID of the virtual network to which the nodes of the Azure-SSIS Integration Runtime will be added.
  final pulumi.Input<String?>? vnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIps': ?publicIps,
      'subnetId': ?subnetId,
      'subnetName': ?subnetName,
      'vnetId': ?vnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIps: pulumi.decodeOptionalInput(
        map['publicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeOptionalInput(
        map['subnetName'],
        pulumi.decodeString,
      ),
      vnetId: pulumi.decodeOptionalInput(map['vnetId'], pulumi.decodeString),
    );
  }
}
