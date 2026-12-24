// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelDestinationMultiplexSettings({
  /// ID of the Multiplex that the encoder is providing output to.
  required final pulumi.Input<String> multiplexId,

  /// Program name of the Multiplex program that the encoder is providing output to.
  required final pulumi.Input<String> programName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiplexId': multiplexId,
      'programName': programName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiplexId: pulumi.decodeInput(map['multiplexId'], pulumi.decodeString),
      programName: pulumi.decodeInput(map['programName'], pulumi.decodeString),
    );
  }
}
