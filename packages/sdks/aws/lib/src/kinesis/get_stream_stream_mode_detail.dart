// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamStreamModeDetail({
  /// Capacity mode of the stream. Either `ON_DEMAND` or `PROVISIONED`.
  required final pulumi.Input<String> streamMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamMode': streamMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamMode: pulumi.decodeInput(map['streamMode'], pulumi.decodeString),
    );
  }
}
