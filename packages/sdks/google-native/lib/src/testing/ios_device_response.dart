// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single iOS device.
class const IosDeviceResponse({
  /// The id of the iOS device to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> iosModelId,

  /// The id of the iOS major software version to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> iosVersionId,

  /// The locale the test device used for testing. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> locale,

  /// How the device is oriented during the test. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> orientation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iosModelId': iosModelId,
      'iosVersionId': iosVersionId,
      'locale': locale,
      'orientation': orientation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iosModelId: pulumi.decodeInput(map['iosModelId'], pulumi.decodeString),
      iosVersionId: pulumi.decodeInput(
        map['iosVersionId'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeInput(map['locale'], pulumi.decodeString),
      orientation: pulumi.decodeInput(map['orientation'], pulumi.decodeString),
    );
  }
}
