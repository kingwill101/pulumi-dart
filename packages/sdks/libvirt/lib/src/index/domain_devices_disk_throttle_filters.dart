// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_throttle_filters_throttle_filter.dart';

class const DomainDevicesDiskThrottleFilters({
  /// Specifies individual throttle filter settings for the disk device.
  final pulumi.Input<List<DomainDevicesDiskThrottleFiltersThrottleFilter>?>?
  throttleFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'throttleFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskThrottleFiltersThrottleFilter>,
            List<Map<String, dynamic>>
          >(
            throttleFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskThrottleFiltersThrottleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      throttleFilters: pulumi.decodeOptionalInput(
        map['throttleFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskThrottleFiltersThrottleFilter.fromMap,
        ),
      ),
    );
  }
}
