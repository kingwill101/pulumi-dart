// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Device details.
class const DeviceDetail({
  /// Resource Id of the device.
  final pulumi.Input<String?>? deviceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deviceResourceId': ?deviceResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceResourceId: pulumi.decodeOptionalInput(
        map['deviceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
