// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_test_response.dart';
import 'ios_test_response.dart';

/// The details about how to run the execution.
class const SpecificationResponse({
  /// An Android mobile test execution specification.
  required final pulumi.Input<AndroidTestResponse> androidTest,

  /// An iOS mobile test execution specification.
  required final pulumi.Input<IosTestResponse> iosTest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidTest':
          pulumi.Input.mapInputValue<AndroidTestResponse, Map<String, dynamic>>(
            androidTest,
            (value) => value.toMap(),
          ),
      'iosTest':
          pulumi.Input.mapInputValue<IosTestResponse, Map<String, dynamic>>(
            iosTest,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidTest: pulumi.decodeObjectInput(
        map['androidTest'],
        AndroidTestResponse.fromMap,
      ),
      iosTest: pulumi.decodeObjectInput(
        map['iosTest'],
        IosTestResponse.fromMap,
      ),
    );
  }
}
