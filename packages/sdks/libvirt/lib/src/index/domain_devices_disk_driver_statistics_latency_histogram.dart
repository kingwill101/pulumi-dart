// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_driver_statistics_latency_histogram_bin.dart';

class const DomainDevicesDiskDriverStatisticsLatencyHistogram({
  final pulumi.Input<
    List<DomainDevicesDiskDriverStatisticsLatencyHistogramBin>?
  >?
  bins,

  /// Sets the type of domain, specifying which hypervisor is to be used for running the virtual machine.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bins':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskDriverStatisticsLatencyHistogramBin>,
            List<Map<String, dynamic>>
          >(
            bins,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskDriverStatisticsLatencyHistogramBin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bins: pulumi.decodeOptionalInput(
        map['bins'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskDriverStatisticsLatencyHistogramBin.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
