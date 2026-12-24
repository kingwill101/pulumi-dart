// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitPhysicalNode({
  /// Specifies the IPv4 address assigned to each physical server on your Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> ipv4Address,

  /// The NETBIOS name of each physical server on your Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Address': ipv4Address, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
