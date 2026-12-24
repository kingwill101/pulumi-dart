// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_traffic_manager_profile_monitor_config_custom_header.dart';

class const GetTrafficManagerProfileMonitorConfig({
  /// One or more `customHeader` blocks as defined below.
  required final pulumi.Input<
    List<GetTrafficManagerProfileMonitorConfigCustomHeader>
  >
  customHeaders,

  /// A list of status code ranges.
  required final pulumi.Input<List<String>> expectedStatusCodeRanges,

  /// The interval used to check the endpoint health from a Traffic Manager probing agent.
  required final pulumi.Input<int> intervalInSeconds,

  /// The path used by the monitoring checks.
  required final pulumi.Input<String> path,

  /// The port number used by the monitoring checks.
  required final pulumi.Input<int> port,

  /// The protocol used by the monitoring checks.
  required final pulumi.Input<String> protocol,

  /// The amount of time the Traffic Manager probing agent should wait before considering that check a failure when a health check probe is sent to the endpoint.
  required final pulumi.Input<int> timeoutInSeconds,

  /// The number of failures a Traffic Manager probing agent tolerates before marking that endpoint as unhealthy.
  required final pulumi.Input<int> toleratedNumberOfFailures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHeaders':
          pulumi.Input.mapInputValue<
            List<GetTrafficManagerProfileMonitorConfigCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetTrafficManagerProfileMonitorConfigCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedStatusCodeRanges': expectedStatusCodeRanges,
      'intervalInSeconds': intervalInSeconds,
      'path': path,
      'port': port,
      'protocol': protocol,
      'timeoutInSeconds': timeoutInSeconds,
      'toleratedNumberOfFailures': toleratedNumberOfFailures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHeaders: pulumi.decodeInput(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTrafficManagerProfileMonitorConfigCustomHeader.fromMap,
        ),
      ),
      expectedStatusCodeRanges: pulumi.decodeInput(
        map['expectedStatusCodeRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      intervalInSeconds: pulumi.decodeInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      toleratedNumberOfFailures: pulumi.decodeInput(
        map['toleratedNumberOfFailures'],
        pulumi.decodeInt,
      ),
    );
  }
}
