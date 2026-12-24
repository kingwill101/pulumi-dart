// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nic_detail.dart';

/// The device Configuration for edge device.
class const DeviceConfiguration({
  /// Device metadata details.
  final pulumi.Input<String?>? deviceMetadata,

  /// NIC Details of device
  final pulumi.Input<List<NicDetail>?>? nicDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceMetadata': ?deviceMetadata,
      'nicDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<NicDetail>,
            List<Map<String, dynamic>>
          >(
            nicDetails,
            (value) => pulumi.Input.encodeList<NicDetail, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceMetadata: pulumi.decodeOptionalInput(
        map['deviceMetadata'],
        pulumi.decodeString,
      ),
      nicDetails: pulumi.decodeOptionalInput(
        map['nicDetails'],
        (value) => pulumi.decodeObjectList(value, NicDetail.fromMap),
      ),
    );
  }
}
