// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_manager_profile_monitor_config_custom_header.dart';

class const TrafficManagerProfileMonitorConfig({
  /// One or more `customHeader` blocks as defined below.
  final pulumi.Input<List<TrafficManagerProfileMonitorConfigCustomHeader>?>?
  customHeaders,

  /// A list of status code ranges in the format of `100-101`.
  final pulumi.Input<List<String>?>? expectedStatusCodeRanges,

  /// The interval used to check the endpoint health from a Traffic Manager probing agent. You can specify two values here: `30` (normal probing) and `10` (fast probing). The default value is `30`.
  final pulumi.Input<int?>? intervalInSeconds,

  /// The path used by the monitoring checks. Required when `protocol` is set to `HTTP` or `HTTPS` - cannot be set when `protocol` is set to `TCP`.
  final pulumi.Input<String?>? path,

  /// The port number used by the monitoring checks.
  required final pulumi.Input<int> port,

  /// The protocol used by the monitoring checks, supported values are `HTTP`, `HTTPS` and `TCP`.
  required final pulumi.Input<String> protocol,

  /// The amount of time the Traffic Manager probing agent should wait before considering that check a failure when a health check probe is sent to the endpoint. If `intervalInSeconds` is set to `30`, then `timeoutInSeconds` can be between `5` and `10`. The default value is `10`. If `intervalInSeconds` is set to `10`, then valid values are between `5` and `9` and `timeoutInSeconds` is required.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// The number of failures a Traffic Manager probing agent tolerates before marking that endpoint as unhealthy. Valid values are between `0` and `9`. The default value is `3`
  final pulumi.Input<int?>? toleratedNumberOfFailures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficManagerProfileMonitorConfigCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficManagerProfileMonitorConfigCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedStatusCodeRanges': ?expectedStatusCodeRanges,
      'intervalInSeconds': ?intervalInSeconds,
      'path': ?path,
      'port': port,
      'protocol': protocol,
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
          TrafficManagerProfileMonitorConfigCustomHeader.fromMap,
        ),
      ),
      expectedStatusCodeRanges: pulumi.decodeOptionalInput(
        map['expectedStatusCodeRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      toleratedNumberOfFailures: pulumi.decodeOptionalInput(
        map['toleratedNumberOfFailures'],
        pulumi.decodeInt,
      ),
    );
  }
}
