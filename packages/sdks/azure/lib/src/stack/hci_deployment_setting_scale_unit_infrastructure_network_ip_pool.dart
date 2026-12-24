// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitInfrastructureNetworkIpPool({
  /// Specifies starting IP address for the management network. A minimum of six free, contiguous IPv4 addresses (excluding your host IPs) are needed for infrastructure services such as clustering. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> endingAddress,

  /// Specifies ending IP address for the management network. A minimum of six free, contiguous IPv4 addresses (excluding your host IPs) are needed for infrastructure services such as clustering. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> startingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endingAddress': endingAddress,
      'startingAddress': startingAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endingAddress: pulumi.decodeInput(
        map['endingAddress'],
        pulumi.decodeString,
      ),
      startingAddress: pulumi.decodeInput(
        map['startingAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
