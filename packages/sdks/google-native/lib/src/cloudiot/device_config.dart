// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The device configuration. Eventually delivered to devices.
class const DeviceConfig({
  /// The device configuration data.
  final pulumi.Input<String?>? binaryData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'binaryData': ?binaryData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryData: pulumi.decodeOptionalInput(
        map['binaryData'],
        pulumi.decodeString,
      ),
    );
  }
}
