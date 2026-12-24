// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitHostNetworkStorageNetwork({
  /// The name of the storage network. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> name,

  /// The name of the network adapter. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> networkAdapterName,

  /// Specifies the ID for the VLAN storage network. This setting is applied to the network interfaces that route the storage and VM migration traffic. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'networkAdapterName': networkAdapterName,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkAdapterName: pulumi.decodeInput(
        map['networkAdapterName'],
        pulumi.decodeString,
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
