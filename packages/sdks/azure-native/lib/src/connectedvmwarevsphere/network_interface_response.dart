// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nic_ipsettings_response.dart';

/// Network Interface model
class const NetworkInterfaceResponse({
  /// Gets or sets the device key value.
  final pulumi.Input<int?>? deviceKey,

  /// Gets or sets the nic ip addresses.
  required final pulumi.Input<List<String>> ipAddresses,

  /// Gets or sets the ipsettings.
  final pulumi.Input<NicIPSettingsResponse?>? ipSettings,

  /// Gets or sets the label of the virtual network in vCenter that the nic is connected to.
  required final pulumi.Input<String> label,

  /// Gets or sets the NIC MAC address.
  required final pulumi.Input<String> macAddress,

  /// Gets or sets the name of the network interface.
  final pulumi.Input<String?>? name,

  /// Gets or sets the ARM Id of the network resource to connect the virtual machine.
  final pulumi.Input<String?>? networkId,

  /// Gets or sets the name of the virtual network in vCenter that the nic is connected to.
  required final pulumi.Input<String> networkMoName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID of the virtual network
  /// that the nic is connected to.
  required final pulumi.Input<String> networkMoRefId,

  /// NIC type
  final pulumi.Input<String?>? nicType,

  /// Gets or sets the power on boot.
  final pulumi.Input<String?>? powerOnBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceKey': ?deviceKey,
      'ipAddresses': ipAddresses,
      'ipSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NicIPSettingsResponse,
            Map<String, dynamic>
          >(ipSettings, (value) => value.toMap()),
      'label': label,
      'macAddress': macAddress,
      'name': ?name,
      'networkId': ?networkId,
      'networkMoName': networkMoName,
      'networkMoRefId': networkMoRefId,
      'nicType': ?nicType,
      'powerOnBoot': ?powerOnBoot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceKey: pulumi.decodeOptionalInput(map['deviceKey'], pulumi.decodeInt),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipSettings: pulumi.decodeOptionalObjectInput(
        map['ipSettings'],
        NicIPSettingsResponse.fromMap,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
      networkMoName: pulumi.decodeInput(
        map['networkMoName'],
        pulumi.decodeString,
      ),
      networkMoRefId: pulumi.decodeInput(
        map['networkMoRefId'],
        pulumi.decodeString,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      powerOnBoot: pulumi.decodeOptionalInput(
        map['powerOnBoot'],
        pulumi.decodeString,
      ),
    );
  }
}
