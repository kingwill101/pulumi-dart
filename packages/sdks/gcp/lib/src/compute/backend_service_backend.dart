// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_backend_custom_metric.dart';

class const BackendServiceBackend({
  /// Specifies the balancing mode for this backend.
  /// For global HTTP(S) or TCP/SSL load balancing, the default is
  /// UTILIZATION. Valid values are UTILIZATION, RATE (for HTTP(S)),
  /// CUSTOM_METRICS (for HTTP(s)) and CONNECTION (for TCP/SSL).
  /// See the [Backend Services Overview](https://cloud.google.com/load-balancing/docs/backend-service#balancing-mode)
  /// for an explanation of load balancing modes.
  /// Default value is `UTILIZATION`.
  /// Possible values are: `UTILIZATION`, `RATE`, `CONNECTION`, `CUSTOM_METRICS`, `IN_FLIGHT`.
  final pulumi.Input<String?>? balancingMode,

  /// A multiplier applied to the group's maximum servicing capacity
  /// (based on UTILIZATION, RATE or CONNECTION).
  /// Default value is 1, which means the group will serve up to 100%
  /// of its configured capacity (depending on balancingMode). A
  /// setting of 0 means the group is completely drained, offering
  /// 0% of its available Capacity. Valid range is [0.0,1.0].
  final pulumi.Input<double?>? capacityScaler,

  /// The set of custom metrics that are used for &lt;code&gt;CUSTOM_METRICS&lt;/code&gt; BalancingMode.
  /// Structure is documented below.
  final pulumi.Input<List<BackendServiceBackendCustomMetric>?>? customMetrics,

  /// An optional description of this resource.
  /// Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The fully-qualified URL of an Instance Group or Network Endpoint
  /// Group resource. In case of instance group this defines the list
  /// of instances that serve traffic. Member virtual machine
  /// instances from each instance group must live in the same zone as
  /// the instance group itself. No two backends in a backend service
  /// are allowed to use same Instance Group resource.
  /// For Network Endpoint Groups this defines list of endpoints. All
  /// endpoints of Network Endpoint Group must be hosted on instances
  /// located in the same zone as the Network Endpoint Group.
  /// Backend services cannot mix Instance Group and
  /// Network Endpoint Group backends.
  /// Note that you must specify an Instance Group or Network Endpoint
  /// Group resource using the fully-qualified URL, rather than a
  /// partial URL.
  required final pulumi.Input<String> group,

  /// The max number of simultaneous connections for the group. Can
  /// be used with either CONNECTION or UTILIZATION balancing modes.
  /// For CONNECTION mode, either maxConnections or one
  /// of maxConnectionsPerInstance or maxConnectionsPerEndpoint,
  /// as appropriate for group type, must be set.
  final pulumi.Input<int?>? maxConnections,

  /// The max number of simultaneous connections that a single backend
  /// network endpoint can handle. This is used to calculate the
  /// capacity of the group. Can be used in either CONNECTION or
  /// UTILIZATION balancing modes.
  /// For CONNECTION mode, either
  /// maxConnections or maxConnectionsPerEndpoint must be set.
  final pulumi.Input<int?>? maxConnectionsPerEndpoint,

  /// The max number of simultaneous connections that a single
  /// backend instance can handle. This is used to calculate the
  /// capacity of the group. Can be used in either CONNECTION or
  /// UTILIZATION balancing modes.
  /// For CONNECTION mode, either maxConnections or
  /// maxConnectionsPerInstance must be set.
  final pulumi.Input<int?>? maxConnectionsPerInstance,

  /// (Optional, Beta)
  /// Defines a maximum number of in-flight requests for the whole NEG
  /// or instance group. Not available if backend's balancingMode is RATE
  /// or CONNECTION.
  final pulumi.Input<int?>? maxInFlightRequests,

  /// (Optional, Beta)
  /// Defines a maximum number of in-flight requests for a single endpoint.
  /// Not available if backend's balancingMode is RATE or CONNECTION.
  final pulumi.Input<int?>? maxInFlightRequestsPerEndpoint,

  /// (Optional, Beta)
  /// Defines a maximum number of in-flight requests for a single VM.
  /// Not available if backend's balancingMode is RATE or CONNECTION.
  final pulumi.Input<int?>? maxInFlightRequestsPerInstance,

  /// The max requests per second (RPS) of the group.
  /// Can be used with either RATE or UTILIZATION balancing modes,
  /// but required if RATE mode. For RATE mode, either maxRate or one
  /// of maxRatePerInstance or maxRatePerEndpoint, as appropriate for
  /// group type, must be set.
  final pulumi.Input<int?>? maxRate,

  /// The max requests per second (RPS) that a single backend network
  /// endpoint can handle. This is used to calculate the capacity of
  /// the group. Can be used in either balancing mode. For RATE mode,
  /// either maxRate or maxRatePerEndpoint must be set.
  final pulumi.Input<double?>? maxRatePerEndpoint,

  /// The max requests per second (RPS) that a single backend
  /// instance can handle. This is used to calculate the capacity of
  /// the group. Can be used in either balancing mode. For RATE mode,
  /// either maxRate or maxRatePerInstance must be set.
  final pulumi.Input<double?>? maxRatePerInstance,

  /// Used when balancingMode is UTILIZATION. This ratio defines the
  /// CPU utilization target for the group. Valid range is [0.0, 1.0].
  final pulumi.Input<double?>? maxUtilization,

  /// This field indicates whether this backend should be fully utilized before sending traffic to backends
  /// with default preference. This field cannot be set when loadBalancingScheme is set to 'EXTERNAL'. The possible values are:
  /// - PREFERRED: Backends with this preference level will be filled up to their capacity limits first,
  /// based on RTT.
  /// - DEFAULT: If preferred backends don't have enough capacity, backends in this layer would be used and
  /// traffic would be assigned based on the load balancing algorithm you use. This is the default
  /// Possible values are: `PREFERRED`, `DEFAULT`.
  final pulumi.Input<String?>? preference,

  /// (Optional, Beta)
  /// This field specifies how long a connection should be kept alive for:
  /// - LONG: Most of the requests are expected to take more than multiple
  /// seconds to finish.
  /// - SHORT: Most requests are expected to finish with a sub-second latency.
  /// Possible values are: `LONG`, `SHORT`.
  final pulumi.Input<String?>? trafficDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balancingMode': ?balancingMode,
      'capacityScaler': ?capacityScaler,
      'customMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceBackendCustomMetric>,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceBackendCustomMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'group': group,
      'maxConnections': ?maxConnections,
      'maxConnectionsPerEndpoint': ?maxConnectionsPerEndpoint,
      'maxConnectionsPerInstance': ?maxConnectionsPerInstance,
      'maxInFlightRequests': ?maxInFlightRequests,
      'maxInFlightRequestsPerEndpoint': ?maxInFlightRequestsPerEndpoint,
      'maxInFlightRequestsPerInstance': ?maxInFlightRequestsPerInstance,
      'maxRate': ?maxRate,
      'maxRatePerEndpoint': ?maxRatePerEndpoint,
      'maxRatePerInstance': ?maxRatePerInstance,
      'maxUtilization': ?maxUtilization,
      'preference': ?preference,
      'trafficDuration': ?trafficDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      balancingMode: pulumi.decodeOptionalInput(
        map['balancingMode'],
        pulumi.decodeString,
      ),
      capacityScaler: pulumi.decodeOptionalInput(
        map['capacityScaler'],
        pulumi.decodeNumber,
      ),
      customMetrics: pulumi.decodeOptionalInput(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendServiceBackendCustomMetric.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      maxConnections: pulumi.decodeOptionalInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxConnectionsPerEndpoint: pulumi.decodeOptionalInput(
        map['maxConnectionsPerEndpoint'],
        pulumi.decodeInt,
      ),
      maxConnectionsPerInstance: pulumi.decodeOptionalInput(
        map['maxConnectionsPerInstance'],
        pulumi.decodeInt,
      ),
      maxInFlightRequests: pulumi.decodeOptionalInput(
        map['maxInFlightRequests'],
        pulumi.decodeInt,
      ),
      maxInFlightRequestsPerEndpoint: pulumi.decodeOptionalInput(
        map['maxInFlightRequestsPerEndpoint'],
        pulumi.decodeInt,
      ),
      maxInFlightRequestsPerInstance: pulumi.decodeOptionalInput(
        map['maxInFlightRequestsPerInstance'],
        pulumi.decodeInt,
      ),
      maxRate: pulumi.decodeOptionalInput(map['maxRate'], pulumi.decodeInt),
      maxRatePerEndpoint: pulumi.decodeOptionalInput(
        map['maxRatePerEndpoint'],
        pulumi.decodeNumber,
      ),
      maxRatePerInstance: pulumi.decodeOptionalInput(
        map['maxRatePerInstance'],
        pulumi.decodeNumber,
      ),
      maxUtilization: pulumi.decodeOptionalInput(
        map['maxUtilization'],
        pulumi.decodeNumber,
      ),
      preference: pulumi.decodeOptionalInput(
        map['preference'],
        pulumi.decodeString,
      ),
      trafficDuration: pulumi.decodeOptionalInput(
        map['trafficDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
