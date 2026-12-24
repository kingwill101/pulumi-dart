// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_config_custom_headers_item.dart';
import 'monitor_config_expected_status_code_ranges_item.dart';

/// Class containing endpoint monitoring settings in a Traffic Manager profile.
class const MonitorConfig({
  /// List of custom headers.
  final pulumi.Input<List<MonitorConfigCustomHeadersItem>?>? customHeaders,

  /// List of expected status code ranges.
  final pulumi.Input<List<MonitorConfigExpectedStatusCodeRangesItem>?>?
  expectedStatusCodeRanges,

  /// The monitor interval for endpoints in this profile. This is the interval at which Traffic Manager will check the health of each endpoint in this profile.
  final pulumi.Input<double?>? intervalInSeconds,

  /// The path relative to the endpoint domain name used to probe for endpoint health.
  final pulumi.Input<String?>? path,

  /// The TCP port used to probe for endpoint health.
  final pulumi.Input<double?>? port,

  /// The profile-level monitoring status of the Traffic Manager profile.
  final pulumi.Input<dynamic>? profileMonitorStatus,

  /// The protocol (HTTP, HTTPS or TCP) used to probe for endpoint health.
  final pulumi.Input<dynamic>? protocol,

  /// The monitor timeout for endpoints in this profile. This is the time that Traffic Manager allows endpoints in this profile to response to the health check.
  final pulumi.Input<double?>? timeoutInSeconds,

  /// The number of consecutive failed health check that Traffic Manager tolerates before declaring an endpoint in this profile Degraded after the next failed health check.
  final pulumi.Input<double?>? toleratedNumberOfFailures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitorConfigCustomHeadersItem>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorConfigCustomHeadersItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedStatusCodeRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitorConfigExpectedStatusCodeRangesItem>,
            List<Map<String, dynamic>>
          >(
            expectedStatusCodeRanges,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorConfigExpectedStatusCodeRangesItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'intervalInSeconds': ?intervalInSeconds,
      'path': ?path,
      'port': ?port,
      'profileMonitorStatus': ?profileMonitorStatus,
      'protocol': ?protocol,
      'timeoutInSeconds': ?timeoutInSeconds,
      'toleratedNumberOfFailures': ?toleratedNumberOfFailures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitorConfigCustomHeadersItem.fromMap,
        ),
      ),
      expectedStatusCodeRanges: pulumi.decodeOptionalInput(
        map['expectedStatusCodeRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitorConfigExpectedStatusCodeRangesItem.fromMap,
        ),
      ),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeNumber,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      profileMonitorStatus: pulumi.decodeOptionalInput(
        map['profileMonitorStatus'],
        (value) => value,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeNumber,
      ),
      toleratedNumberOfFailures: pulumi.decodeOptionalInput(
        map['toleratedNumberOfFailures'],
        pulumi.decodeNumber,
      ),
    );
  }
}
