// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A test of an iOS application that uses the XCTest framework.
class const IosXcTestResponse({
  /// Bundle ID of the app.
  required final pulumi.Input<String> bundleId,

  /// Xcode version that the test was run with.
  required final pulumi.Input<String> xcodeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': bundleId,
      'xcodeVersion': xcodeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      xcodeVersion: pulumi.decodeInput(
        map['xcodeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
