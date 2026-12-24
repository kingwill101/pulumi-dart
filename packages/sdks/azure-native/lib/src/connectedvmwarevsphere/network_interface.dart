// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nic_ipsettings.dart';

/// Network Interface model
class const NetworkInterface({
  /// Gets or sets the device key value.
  final pulumi.Input<int?>? deviceKey,

  /// Gets or sets the ipsettings.
  final pulumi.Input<NicIPSettings?>? ipSettings,

  /// Gets or sets the name of the network interface.
  final pulumi.Input<String?>? name,

  /// Gets or sets the ARM Id of the network resource to connect the virtual machine.
  final pulumi.Input<String?>? networkId,

  /// NIC type
  final pulumi.Input<dynamic>? nicType,

  /// Gets or sets the power on boot.
  final pulumi.Input<dynamic>? powerOnBoot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceKey': ?deviceKey,
      'ipSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NicIPSettings,
            Map<String, dynamic>
          >(ipSettings, (value) => value.toMap()),
      'name': ?name,
      'networkId': ?networkId,
      'nicType': ?nicType,
      'powerOnBoot': ?powerOnBoot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceKey: pulumi.decodeOptionalInput(map['deviceKey'], pulumi.decodeInt),
      ipSettings: pulumi.decodeOptionalObjectInput(
        map['ipSettings'],
        NicIPSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], (value) => value),
      powerOnBoot: pulumi.decodeOptionalInput(
        map['powerOnBoot'],
        (value) => value,
      ),
    );
  }
}
