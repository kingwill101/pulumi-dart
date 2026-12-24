// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitHostNetworkIntentAdapterPropertyOverride({
  /// The jumbo frame size of the adapter. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? jumboPacket,

  /// The network direct of the adapter. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? networkDirect,

  /// The network direct technology of the adapter. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? networkDirectTechnology,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jumboPacket': ?jumboPacket,
      'networkDirect': ?networkDirect,
      'networkDirectTechnology': ?networkDirectTechnology,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jumboPacket: pulumi.decodeOptionalInput(
        map['jumboPacket'],
        pulumi.decodeString,
      ),
      networkDirect: pulumi.decodeOptionalInput(
        map['networkDirect'],
        pulumi.decodeString,
      ),
      networkDirectTechnology: pulumi.decodeOptionalInput(
        map['networkDirectTechnology'],
        pulumi.decodeString,
      ),
    );
  }
}
