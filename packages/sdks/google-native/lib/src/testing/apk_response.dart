// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';

/// An Android package file to install.
class const ApkResponse({
  /// The path to an APK to be installed on the device before the test begins.
  required final pulumi.Input<FileReferenceResponse> location,

  /// The java package for the APK to be installed. Value is determined by examining the application's manifest.
  required final pulumi.Input<String> packageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'packageName': packageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeObjectInput(
        map['location'],
        FileReferenceResponse.fromMap,
      ),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
    );
  }
}
