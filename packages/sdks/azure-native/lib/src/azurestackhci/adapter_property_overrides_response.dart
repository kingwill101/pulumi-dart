// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AdapterPropertyOverrides of a cluster.
class const AdapterPropertyOverridesResponse({
  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<String?>? jumboPacket,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<String?>? networkDirect,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation. Expected values are 'iWARP', 'RoCEv2', 'RoCE'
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
