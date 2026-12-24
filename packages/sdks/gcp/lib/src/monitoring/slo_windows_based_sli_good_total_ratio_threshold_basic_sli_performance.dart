// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slo_windows_based_sli_good_total_ratio_threshold_basic_sli_performance_availability.dart';
import 'slo_windows_based_sli_good_total_ratio_threshold_basic_sli_performance_latency.dart';

class const SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformance({
  /// Availability based SLI, dervied from count of requests made to this service that return successfully.
  /// Structure is documented below.
  final pulumi.Input<
    SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceAvailability?
  >?
  availability,

  /// Parameters for a latency threshold SLI.
  /// Structure is documented below.
  final pulumi.Input<
    SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceLatency?
  >?
  latency,

  /// An optional set of locations to which this SLI is relevant.
  /// Telemetry from other locations will not be used to calculate
  /// performance for this SLI. If omitted, this SLI applies to all
  /// locations in which the Service has activity. For service types
  /// that don't support breaking down by location, setting this
  /// field will result in an error.
  final pulumi.Input<List<String>?>? locations,

  /// An optional set of RPCs to which this SLI is relevant.
  /// Telemetry from other methods will not be used to calculate
  /// performance for this SLI. If omitted, this SLI applies to all
  /// the Service's methods. For service types that don't support
  /// breaking down by method, setting this field will result in an
  /// error.
  final pulumi.Input<List<String>?>? methods,

  /// The set of API versions to which this SLI is relevant.
  /// Telemetry from other API versions will not be used to
  /// calculate performance for this SLI. If omitted,
  /// this SLI applies to all API versions. For service types
  /// that don't support breaking down by version, setting this
  /// field will result in an error.
  final pulumi.Input<List<String>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceAvailability,
            Map<String, dynamic>
          >(availability, (value) => value.toMap()),
      'latency':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceLatency,
            Map<String, dynamic>
          >(latency, (value) => value.toMap()),
      'locations': ?locations,
      'methods': ?methods,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availability: pulumi.decodeOptionalObjectInput(
        map['availability'],
        SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceAvailability
            .fromMap,
      ),
      latency: pulumi.decodeOptionalObjectInput(
        map['latency'],
        SloWindowsBasedSliGoodTotalRatioThresholdBasicSliPerformanceLatency
            .fromMap,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
