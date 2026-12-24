// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesAudioPulseAudioOutputSettings({
  /// Private communication channels between host and guest
  final pulumi.Input<double?>? channels,
  final pulumi.Input<String?>? format,

  /// Configures the frequency of timer interrupts for managing clock updates.
  final pulumi.Input<double?>? frequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channels': ?channels,
      'format': ?format,
      'frequency': ?frequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channels: pulumi.decodeOptionalInput(
        map['channels'],
        pulumi.decodeNumber,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeNumber,
      ),
    );
  }
}
