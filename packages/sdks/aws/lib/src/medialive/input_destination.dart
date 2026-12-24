// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InputDestination({
  /// Unique name for the location the RTMP stream is being pushed to.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamName': streamName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
