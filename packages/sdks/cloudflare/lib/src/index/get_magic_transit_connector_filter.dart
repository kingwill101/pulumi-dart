// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitConnectorFilter({
  /// Filter connectors by device type.
  /// Available values: "MANAGED", "LICENSED".
  final pulumi.Input<String?>? deviceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deviceType': ?deviceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceType: pulumi.decodeOptionalInput(
        map['deviceType'],
        pulumi.decodeString,
      ),
    );
  }
}
