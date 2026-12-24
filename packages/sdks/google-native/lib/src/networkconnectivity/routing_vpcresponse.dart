// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RoutingVPC contains information about the VPC networks associated with the spokes of a Network Connectivity Center hub.
class const RoutingVPCResponse({
  /// If true, indicates that this VPC network is currently associated with spokes that use the data transfer feature (spokes where the site_to_site_data_transfer field is set to true). If you create new spokes that use data transfer, they must be associated with this VPC network. At most, one VPC network will have this field set to true.
  required final pulumi.Input<bool> requiredForNewSiteToSiteDataTransferSpokes,

  /// The URI of the VPC network.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requiredForNewSiteToSiteDataTransferSpokes':
          requiredForNewSiteToSiteDataTransferSpokes,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requiredForNewSiteToSiteDataTransferSpokes: pulumi.decodeInput(
        map['requiredForNewSiteToSiteDataTransferSpokes'],
        pulumi.decodeBool,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
