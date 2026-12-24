// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device_response.dart';
import 'ios_device_response.dart';

/// The environment in which the test is run.
class const EnvironmentResponse({
  /// An Android device which must be used with an Android test.
  required final pulumi.Input<AndroidDeviceResponse> androidDevice,

  /// An iOS device which must be used with an iOS test.
  required final pulumi.Input<IosDeviceResponse> iosDevice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidDevice':
          pulumi.Input.mapInputValue<
            AndroidDeviceResponse,
            Map<String, dynamic>
          >(androidDevice, (value) => value.toMap()),
      'iosDevice':
          pulumi.Input.mapInputValue<IosDeviceResponse, Map<String, dynamic>>(
            iosDevice,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidDevice: pulumi.decodeObjectInput(
        map['androidDevice'],
        AndroidDeviceResponse.fromMap,
      ),
      iosDevice: pulumi.decodeObjectInput(
        map['iosDevice'],
        IosDeviceResponse.fromMap,
      ),
    );
  }
}
