// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device_response.dart';

/// A list of Android device configurations in which the test is to be executed.
class const AndroidDeviceListResponse({
  /// A list of Android devices.
  required final pulumi.Input<List<AndroidDeviceResponse>> androidDevices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidDevices':
          pulumi.Input.mapInputValue<
            List<AndroidDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            androidDevices,
            (value) =>
                pulumi.Input.encodeList<
                  AndroidDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidDevices: pulumi.decodeInput(
        map['androidDevices'],
        (value) =>
            pulumi.decodeObjectList(value, AndroidDeviceResponse.fromMap),
      ),
    );
  }
}
