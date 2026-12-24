// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';

/// A test that explores an iOS application on an iOS device.
class const IosRoboTestResponse({
  /// The bundle ID for the app-under-test. This is determined by examining the application's "Info.plist" file.
  required final pulumi.Input<String> appBundleId,

  /// The ipa stored at this file should be used to run the test.
  required final pulumi.Input<FileReferenceResponse> appIpa,

  /// An optional Roboscript to customize the crawl. See https://firebase.google.com/docs/test-lab/android/robo-scripts-reference for more information about Roboscripts.
  required final pulumi.Input<FileReferenceResponse> roboScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBundleId': appBundleId,
      'appIpa':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(appIpa, (value) => value.toMap()),
      'roboScript':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(roboScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBundleId: pulumi.decodeInput(map['appBundleId'], pulumi.decodeString),
      appIpa: pulumi.decodeObjectInput(
        map['appIpa'],
        FileReferenceResponse.fromMap,
      ),
      roboScript: pulumi.decodeObjectInput(
        map['roboScript'],
        FileReferenceResponse.fromMap,
      ),
    );
  }
}
