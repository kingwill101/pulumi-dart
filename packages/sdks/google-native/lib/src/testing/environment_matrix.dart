// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_device_list.dart';
import 'android_matrix.dart';
import 'ios_device_list.dart';

/// The matrix of environments in which the test is to be executed.
class const EnvironmentMatrix({
  /// A list of Android devices; the test will be run only on the specified devices.
  final pulumi.Input<AndroidDeviceList?>? androidDeviceList,

  /// A matrix of Android devices.
  final pulumi.Input<AndroidMatrix?>? androidMatrix,

  /// A list of iOS devices.
  final pulumi.Input<IosDeviceList?>? iosDeviceList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidDeviceList':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidDeviceList,
            Map<String, dynamic>
          >(androidDeviceList, (value) => value.toMap()),
      'androidMatrix':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidMatrix,
            Map<String, dynamic>
          >(androidMatrix, (value) => value.toMap()),
      'iosDeviceList':
          ?pulumi.Input.mapOptionalInputValue<
            IosDeviceList,
            Map<String, dynamic>
          >(iosDeviceList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidDeviceList: pulumi.decodeOptionalObjectInput(
        map['androidDeviceList'],
        AndroidDeviceList.fromMap,
      ),
      androidMatrix: pulumi.decodeOptionalObjectInput(
        map['androidMatrix'],
        AndroidMatrix.fromMap,
      ),
      iosDeviceList: pulumi.decodeOptionalObjectInput(
        map['iosDeviceList'],
        IosDeviceList.fromMap,
      ),
    );
  }
}
