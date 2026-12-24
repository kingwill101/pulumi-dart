// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A test of an iOS application that uses the XCTest framework.
class const IosXcTest({
  /// Bundle ID of the app.
  final pulumi.Input<String?>? bundleId,

  /// Xcode version that the test was run with.
  final pulumi.Input<String?>? xcodeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': ?bundleId,
      'xcodeVersion': ?xcodeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      xcodeVersion: pulumi.decodeOptionalInput(
        map['xcodeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
