// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference.dart';

/// A test that explores an iOS application on an iOS device.
class const IosRoboTest({
  /// The bundle ID for the app-under-test. This is determined by examining the application's "Info.plist" file.
  final pulumi.Input<String?>? appBundleId,

  /// The ipa stored at this file should be used to run the test.
  required final pulumi.Input<FileReference> appIpa,

  /// An optional Roboscript to customize the crawl. See https://firebase.google.com/docs/test-lab/android/robo-scripts-reference for more information about Roboscripts.
  final pulumi.Input<FileReference?>? roboScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBundleId': ?appBundleId,
      'appIpa': pulumi.Input.mapInputValue<FileReference, Map<String, dynamic>>(
        appIpa,
        (value) => value.toMap(),
      ),
      'roboScript':
          ?pulumi.Input.mapOptionalInputValue<
            FileReference,
            Map<String, dynamic>
          >(roboScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBundleId: pulumi.decodeOptionalInput(
        map['appBundleId'],
        pulumi.decodeString,
      ),
      appIpa: pulumi.decodeObjectInput(map['appIpa'], FileReference.fromMap),
      roboScript: pulumi.decodeOptionalObjectInput(
        map['roboScript'],
        FileReference.fromMap,
      ),
    );
  }
}
