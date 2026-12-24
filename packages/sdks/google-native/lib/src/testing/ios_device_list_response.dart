// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ios_device_response.dart';

/// A list of iOS device configurations in which the test is to be executed.
class const IosDeviceListResponse({
  /// A list of iOS devices.
  required final pulumi.Input<List<IosDeviceResponse>> iosDevices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iosDevices':
          pulumi.Input.mapInputValue<
            List<IosDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            iosDevices,
            (value) =>
                pulumi.Input.encodeList<
                  IosDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iosDevices: pulumi.decodeInput(
        map['iosDevices'],
        (value) => pulumi.decodeObjectList(value, IosDeviceResponse.fromMap),
      ),
    );
  }
}
