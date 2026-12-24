// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Network Adapter configuration of a DataBox.
class const ApplianceNetworkConfigurationResponse({
  /// Mac Address.
  required final pulumi.Input<String> macAddress,

  /// Name of the network.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'macAddress': macAddress, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
