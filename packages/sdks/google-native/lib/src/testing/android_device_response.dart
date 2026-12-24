// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single Android device.
class const AndroidDeviceResponse({
  /// The id of the Android device to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> androidModelId,

  /// The id of the Android OS version to be used. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> androidVersionId,

  /// The locale the test device used for testing. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> locale,

  /// How the device is oriented during the test. Use the TestEnvironmentDiscoveryService to get supported options.
  required final pulumi.Input<String> orientation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidModelId': androidModelId,
      'androidVersionId': androidVersionId,
      'locale': locale,
      'orientation': orientation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidModelId: pulumi.decodeInput(
        map['androidModelId'],
        pulumi.decodeString,
      ),
      androidVersionId: pulumi.decodeInput(
        map['androidVersionId'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeInput(map['locale'], pulumi.decodeString),
      orientation: pulumi.decodeInput(map['orientation'], pulumi.decodeString),
    );
  }
}
