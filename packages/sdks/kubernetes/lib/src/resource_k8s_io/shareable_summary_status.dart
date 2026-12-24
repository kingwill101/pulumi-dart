// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shareable_capacity_status.dart';

/// ShareableSummaryStatus reports aggregate capacity for a pool that contains devices with AllowMultipleAllocations.
class const ShareableSummaryStatus({
  /// Capacity reports aggregate total, consumed, and available amounts per shareable capacity key across the pool.
  final pulumi.Input<List<ShareableCapacityStatus>?>? capacity,

  /// FullyAvailableDevices is the number of shareable devices with no capacity consumed.
  required final pulumi.Input<int> fullyAvailableDevices,

  /// PartiallyAvailableDevices is the number of shareable devices with some but not all capacity consumed.
  required final pulumi.Input<int> partiallyAvailableDevices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareableCapacityStatus>,
            List<Map<String, dynamic>>
          >(
            capacity,
            (value) =>
                pulumi.Input.encodeList<
                  ShareableCapacityStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fullyAvailableDevices': fullyAvailableDevices,
      'partiallyAvailableDevices': partiallyAvailableDevices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        (value) =>
            pulumi.decodeObjectList(value, ShareableCapacityStatus.fromMap),
      ),
      fullyAvailableDevices: pulumi.decodeInput(
        map['fullyAvailableDevices'],
        pulumi.decodeInt,
      ),
      partiallyAvailableDevices: pulumi.decodeInput(
        map['partiallyAvailableDevices'],
        pulumi.decodeInt,
      ),
    );
  }
}
