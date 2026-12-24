// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPortOptions({
  /// Specifies whether the network port is isolated, preventing traffic flow from other ports.
  final pulumi.Input<String?>? isolated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isolated': ?isolated};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolated: pulumi.decodeOptionalInput(
        map['isolated'],
        pulumi.decodeString,
      ),
    );
  }
}
