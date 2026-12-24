// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device_list_response.dart';
import 'android_matrix_response.dart';
import 'ios_device_list_response.dart';

/// The matrix of environments in which the test is to be executed.
class const EnvironmentMatrixResponse({
  /// A list of Android devices; the test will be run only on the specified devices.
  required final pulumi.Input<AndroidDeviceListResponse> androidDeviceList,

  /// A matrix of Android devices.
  required final pulumi.Input<AndroidMatrixResponse> androidMatrix,

  /// A list of iOS devices.
  required final pulumi.Input<IosDeviceListResponse> iosDeviceList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidDeviceList':
          pulumi.Input.mapInputValue<
            AndroidDeviceListResponse,
            Map<String, dynamic>
          >(androidDeviceList, (value) => value.toMap()),
      'androidMatrix':
          pulumi.Input.mapInputValue<
            AndroidMatrixResponse,
            Map<String, dynamic>
          >(androidMatrix, (value) => value.toMap()),
      'iosDeviceList':
          pulumi.Input.mapInputValue<
            IosDeviceListResponse,
            Map<String, dynamic>
          >(iosDeviceList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidDeviceList: pulumi.decodeObjectInput(
        map['androidDeviceList'],
        AndroidDeviceListResponse.fromMap,
      ),
      androidMatrix: pulumi.decodeObjectInput(
        map['androidMatrix'],
        AndroidMatrixResponse.fromMap,
      ),
      iosDeviceList: pulumi.decodeObjectInput(
        map['iosDeviceList'],
        IosDeviceListResponse.fromMap,
      ),
    );
  }
}
