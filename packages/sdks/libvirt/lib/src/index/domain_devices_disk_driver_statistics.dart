// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_driver_statistics_latency_histogram.dart';
import 'domain_devices_disk_driver_statistics_statistic.dart';

class const DomainDevicesDiskDriverStatistics({
  final pulumi.Input<List<DomainDevicesDiskDriverStatisticsLatencyHistogram>?>?
  latencyHistograms,
  final pulumi.Input<List<DomainDevicesDiskDriverStatisticsStatistic>?>?
  statistics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latencyHistograms':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskDriverStatisticsLatencyHistogram>,
            List<Map<String, dynamic>>
          >(
            latencyHistograms,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskDriverStatisticsLatencyHistogram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statistics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskDriverStatisticsStatistic>,
            List<Map<String, dynamic>>
          >(
            statistics,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskDriverStatisticsStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latencyHistograms: pulumi.decodeOptionalInput(
        map['latencyHistograms'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskDriverStatisticsLatencyHistogram.fromMap,
        ),
      ),
      statistics: pulumi.decodeOptionalInput(
        map['statistics'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskDriverStatisticsStatistic.fromMap,
        ),
      ),
    );
  }
}
