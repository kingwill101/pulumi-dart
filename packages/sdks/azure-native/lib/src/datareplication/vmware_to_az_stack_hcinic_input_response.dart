// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareToAzStackHCI NIC properties.
class const VMwareToAzStackHCINicInputResponse({
  /// Gets or sets the NIC label.
  required final pulumi.Input<String> label,

  /// Gets or sets the network name.
  required final pulumi.Input<String> networkName,

  /// Gets or sets the NIC Id.
  required final pulumi.Input<String> nicId,

  /// Gets or sets the selection type of the NIC.
  required final pulumi.Input<String> selectionTypeForFailover,

  /// Gets or sets the target network Id within AzStackHCI Cluster.
  required final pulumi.Input<String> targetNetworkId,

  /// Gets or sets the target test network Id within AzStackHCI Cluster.
  required final pulumi.Input<String> testNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': label,
      'networkName': networkName,
      'nicId': nicId,
      'selectionTypeForFailover': selectionTypeForFailover,
      'targetNetworkId': targetNetworkId,
      'testNetworkId': testNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      nicId: pulumi.decodeInput(map['nicId'], pulumi.decodeString),
      selectionTypeForFailover: pulumi.decodeInput(
        map['selectionTypeForFailover'],
        pulumi.decodeString,
      ),
      targetNetworkId: pulumi.decodeInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      testNetworkId: pulumi.decodeInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
