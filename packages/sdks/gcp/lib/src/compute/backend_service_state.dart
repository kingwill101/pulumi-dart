// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_backend.dart';
import 'backend_service_cdn_policy.dart';
import 'backend_service_circuit_breakers.dart';
import 'backend_service_consistent_hash.dart';
import 'backend_service_custom_metric.dart';
import 'backend_service_dynamic_forwarding.dart';
import 'backend_service_iap.dart';
import 'backend_service_locality_lb_policy.dart';
import 'backend_service_log_config.dart';
import 'backend_service_max_stream_duration.dart';
import 'backend_service_network_pass_through_lb_traffic_policy.dart';
import 'backend_service_outlier_detection.dart';
import 'backend_service_params.dart';
import 'backend_service_security_settings.dart';
import 'backend_service_strong_session_affinity_cookie.dart';
import 'backend_service_tls_settings.dart';

/// Input properties used for looking up and filtering BackendService resources.
class const BackendServiceState({
  /// Lifetime of cookies in seconds if sessionAffinity is
  /// GENERATED_COOKIE. If set to 0, the cookie is non-persistent and lasts
  /// only until the end of the browser session (or equivalent). The
  /// maximum allowed value for TTL is one day.
  /// When the load balancing scheme is INTERNAL, this field is not used.
  final pulumi.Input<int?>? affinityCookieTtlSec,

  /// The set of backends that serve this BackendService.
  /// Structure is documented below.
  final pulumi.Input<List<BackendServiceBackend>?>? backends,

  /// Cloud CDN configuration for this BackendService.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceCdnPolicy?>? cdnPolicy,

  /// Settings controlling the volume of connections to a backend service. This field
  /// is applicable only when the loadBalancingScheme is set to INTERNAL_SELF_MANAGED.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceCircuitBreakers?>? circuitBreakers,

  /// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
  /// Possible values are: `AUTOMATIC`, `DISABLED`.
  final pulumi.Input<String?>? compressionMode,

  /// Time for which instance will be drained (not accept new
  /// connections, but still work to finish started).
  final pulumi.Input<int?>? connectionDrainingTimeoutSec,

  /// Consistent Hash-based load balancing can be used to provide soft session
  /// affinity based on HTTP headers, cookies or other properties. This load balancing
  /// policy is applicable only for HTTP connections. The affinity to a particular
  /// destination host will be lost when one or more hosts are added/removed from the
  /// destination service. This field specifies parameters that control consistent
  /// hashing. This field only applies if the loadBalancingScheme is set to
  /// INTERNAL_SELF_MANAGED. This field is only applicable when localityLbPolicy is
  /// set to MAGLEV or RING_HASH.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceConsistentHash?>? consistentHash,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// List of custom metrics that are used for the WEIGHTED_ROUND_ROBIN locality_lb_policy.
  /// Structure is documented below.
  final pulumi.Input<List<BackendServiceCustomMetric>?>? customMetrics,

  /// Headers that the HTTP/S load balancer should add to proxied
  /// requests.
  final pulumi.Input<List<String>?>? customRequestHeaders,

  /// Headers that the HTTP/S load balancer should add to proxied
  /// responses.
  final pulumi.Input<List<String>?>? customResponseHeaders,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// (Optional, Beta)
  /// Dynamic forwarding configuration. This field is used to configure the backend service with dynamic forwarding
  /// feature which together with Service Extension allows customized and complex routing logic.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceDynamicForwarding?>? dynamicForwarding,

  /// The resource URL for the edge security policy associated with this backend service.
  final pulumi.Input<String?>? edgeSecurityPolicy,

  /// If true, enable Cloud CDN for this BackendService.
  final pulumi.Input<bool?>? enableCdn,

  /// Specifies the canary migration state. Possible values are PREPARE, TEST_BY_PERCENTAGE, and
  /// TEST_ALL_TRAFFIC.
  /// To begin the migration from EXTERNAL to EXTERNAL_MANAGED, the state must be changed to
  /// PREPARE. The state must be changed to TEST_ALL_TRAFFIC before the loadBalancingScheme can be
  /// changed to EXTERNAL_MANAGED. Optionally, the TEST_BY_PERCENTAGE state can be used to migrate
  /// traffic by percentage using externalManagedMigrationTestingPercentage.
  /// Rolling back a migration requires the states to be set in reverse order. So changing the
  /// scheme from EXTERNAL_MANAGED to EXTERNAL requires the state to be set to TEST_ALL_TRAFFIC at
  /// the same time. Optionally, the TEST_BY_PERCENTAGE state can be used to migrate some traffic
  /// back to EXTERNAL or PREPARE can be used to migrate all traffic back to EXTERNAL.
  /// Possible values are: `PREPARE`, `TEST_BY_PERCENTAGE`, `TEST_ALL_TRAFFIC`.
  final pulumi.Input<String?>? externalManagedMigrationState,

  /// Determines the fraction of requests that should be processed by the Global external
  /// Application Load Balancer.
  /// The value of this field must be in the range [0, 100].
  /// Session affinity options will slightly affect this routing behavior, for more details,
  /// see: Session Affinity.
  /// This value can only be set if the loadBalancingScheme in the backend service is set to
  /// EXTERNAL (when using the Classic ALB) and the migration state is TEST_BY_PERCENTAGE.
  final pulumi.Input<double?>? externalManagedMigrationTestingPercentage,

  /// Fingerprint of this resource. A hash of the contents stored in this
  /// object. This field is used in optimistic locking.
  final pulumi.Input<String?>? fingerprint,

  /// The unique identifier for the resource. This identifier is defined by the server.
  final pulumi.Input<int?>? generatedId,

  /// The set of URLs to the HttpHealthCheck or HttpsHealthCheck resource
  /// for health checking this BackendService. Currently at most one health
  /// check can be specified.
  /// A health check must be specified unless the backend service uses an internet
  /// or serverless NEG as a backend.
  /// For internal load balancing, a URL to a HealthCheck resource must be specified instead.
  final pulumi.Input<String?>? healthChecks,

  /// Settings for enabling Cloud Identity Aware Proxy.
  /// If OAuth client is not set, the Google-managed OAuth client is used.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceIap?>? iap,

  /// Specifies preference of traffic to the backend (from the proxy and from the client for proxyless gRPC).
  /// Possible values are: `IPV4_ONLY`, `PREFER_IPV6`, `IPV6_ONLY`.
  final pulumi.Input<String?>? ipAddressSelectionPolicy,

  /// Indicates whether the backend service will be used with internal or
  /// external load balancing. A backend service created for one type of
  /// load balancing cannot be used with the other. For more information, refer to
  /// [Choosing a load balancer](https://cloud.google.com/load-balancing/docs/backend-service).
  /// Default value is `EXTERNAL_MANAGED`.
  /// Possible values are: `EXTERNAL`, `INTERNAL_SELF_MANAGED`, `INTERNAL_MANAGED`, `EXTERNAL_MANAGED`, `EXTERNAL_PASSTHROUGH`.
  final pulumi.Input<String?>? loadBalancingScheme,

  /// A list of locality load balancing policies to be used in order of
  /// preference. Either the policy or the customPolicy field should be set.
  /// Overrides any value set in the localityLbPolicy field.
  /// localityLbPolicies is only supported when the BackendService is referenced
  /// by a URL Map that is referenced by a target gRPC proxy that has the
  /// validateForProxyless field set to true.
  /// Structure is documented below.
  final pulumi.Input<List<BackendServiceLocalityLbPolicy>?>? localityLbPolicies,

  /// The load balancing algorithm used within the scope of the locality.
  /// The possible values are:
  /// * `ROUND_ROBIN`: This is a simple policy in which each healthy backend
  /// is selected in round robin order.
  /// * `LEAST_REQUEST`: An O(1) algorithm which selects two random healthy
  /// hosts and picks the host which has fewer active requests.
  /// * `RING_HASH`: The ring/modulo hash load balancer implements consistent
  /// hashing to backends. The algorithm has the property that the
  /// addition/removal of a host from a set of N hosts only affects
  /// 1/N of the requests.
  /// * `RANDOM`: The load balancer selects a random healthy host.
  /// * `ORIGINAL_DESTINATION`: Backend host is selected based on the client
  /// connection metadata, i.e., connections are opened
  /// to the same address as the destination address of
  /// the incoming connection before the connection
  /// was redirected to the load balancer.
  /// * `MAGLEV`: used as a drop in replacement for the ring hash load balancer.
  /// Maglev is not as stable as ring hash but has faster table lookup
  /// build times and host selection times. For more information about
  /// Maglev, refer to https://ai.google/research/pubs/pub44824
  /// * `WEIGHTED_MAGLEV`: Per-instance weighted Load Balancing via health check
  /// reported weights. Only applicable to loadBalancingScheme
  /// EXTERNAL. If set, the Backend Service must
  /// configure a non legacy HTTP-based Health Check, and
  /// health check replies are expected to contain
  /// non-standard HTTP response header field
  /// X-Load-Balancing-Endpoint-Weight to specify the
  /// per-instance weights. If set, Load Balancing is weight
  /// based on the per-instance weights reported in the last
  /// processed health check replies, as long as every
  /// instance either reported a valid weight or had
  /// UNAVAILABLE_WEIGHT. Otherwise, Load Balancing remains
  /// equal-weight.
  /// * `WEIGHTED_ROUND_ROBIN`: Per-endpoint weighted round-robin Load Balancing using weights computed
  /// from Backend reported Custom Metrics. If set, the Backend Service
  /// responses are expected to contain non-standard HTTP response header field
  /// X-Endpoint-Load-Metrics. The reported metrics
  /// to use for computing the weights are specified via the
  /// backends[].customMetrics fields.
  /// localityLbPolicy is applicable to either:
  /// * A regional backend service with the serviceProtocol set to HTTP, HTTPS, HTTP2 or H2C,
  /// and loadBalancingScheme set to INTERNAL_MANAGED.
  /// * A global backend service with the loadBalancingScheme set to INTERNAL_SELF_MANAGED.
  /// * A regional backend service with loadBalancingScheme set to EXTERNAL (External Network
  /// Load Balancing). Only MAGLEV and WEIGHTED_MAGLEV values are possible for External
  /// Network Load Balancing. The default is MAGLEV.
  /// If sessionAffinity is not NONE, and localityLbPolicy is not set to MAGLEV, WEIGHTED_MAGLEV,
  /// or RING_HASH, session affinity settings will not take effect.
  /// Only ROUND_ROBIN and RING_HASH are supported when the backend service is referenced
  /// by a URL map that is bound to target gRPC proxy that has validateForProxyless
  /// field set to true.
  /// Possible values are: `ROUND_ROBIN`, `LEAST_REQUEST`, `RING_HASH`, `RANDOM`, `ORIGINAL_DESTINATION`, `MAGLEV`, `WEIGHTED_MAGLEV`, `WEIGHTED_ROUND_ROBIN`.
  final pulumi.Input<String?>? localityLbPolicy,

  /// This field denotes the logging options for the load balancer traffic served by this backend service.
  /// If logging is enabled, logs will be exported to Stackdriver.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceLogConfig?>? logConfig,

  /// Specifies the default maximum duration (timeout) for streams to this service. Duration is computed from the
  /// beginning of the stream until the response has been completely processed, including all retries. A stream that
  /// does not complete in this duration is closed.
  /// If not specified, there will be no timeout limit, i.e. the maximum duration is infinite.
  /// This value can be overridden in the PathMatcher configuration of the UrlMap that references this backend service.
  /// This field is only allowed when the loadBalancingScheme of the backend service is INTERNAL_SELF_MANAGED.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceMaxStreamDuration?>? maxStreamDuration,

  /// Name of the resource. Provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035. Specifically, the name must be 1-63 characters long and match
  /// the regular expression `a-z?` which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// (Optional, Beta)
  /// Configures traffic steering properties of internal passthrough Network Load Balancers.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceNetworkPassThroughLbTrafficPolicy?>?
  networkPassThroughLbTrafficPolicy,

  /// Settings controlling eviction of unhealthy hosts from the load balancing pool.
  /// Applicable backend service types can be a global backend service with the
  /// loadBalancingScheme set to INTERNAL_SELF_MANAGED or EXTERNAL_MANAGED.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceOutlierDetection?>? outlierDetection,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<BackendServiceParams?>? params,

  /// Name of backend port. The same name should appear in the instance
  /// groups referenced by this service. Required when the load balancing
  /// scheme is EXTERNAL.
  final pulumi.Input<String?>? portName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The protocol this BackendService uses to communicate with backends.
  /// The default is HTTP. Possible values are HTTP, HTTPS, HTTP2, H2C, TCP, SSL, UDP
  /// or GRPC. Refer to the documentation for the load balancers or for Traffic Director
  /// for more information. Must be set to GRPC when the backend service is referenced
  /// by a URL map that is bound to target gRPC proxy.
  /// Possible values are: `HTTP`, `HTTPS`, `HTTP2`, `TCP`, `SSL`, `UDP`, `GRPC`, `UNSPECIFIED`, `H2C`.
  final pulumi.Input<String?>? protocol,

  /// The security policy associated with this backend service.
  final pulumi.Input<String?>? securityPolicy,

  /// The security settings that apply to this backend service. This field is applicable to either
  /// a regional backend service with the serviceProtocol set to HTTP, HTTPS, HTTP2 or H2C, and
  /// loadBalancingScheme set to INTERNAL_MANAGED; or a global backend service with the
  /// loadBalancingScheme set to INTERNAL_SELF_MANAGED.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceSecuritySettings?>? securitySettings,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// URL to networkservices.ServiceLbPolicy resource.
  /// Can only be set if load balancing scheme is EXTERNAL_MANAGED, INTERNAL_MANAGED or INTERNAL_SELF_MANAGED. For a global backend service, the service lb policy must be global. For a regional backend service, the service lb policy must be regional and in the same region.
  final pulumi.Input<String?>? serviceLbPolicy,

  /// Type of session affinity to use. The default is NONE. Session affinity is
  /// not applicable if the protocol is UDP.
  /// Possible values are: `NONE`, `CLIENT_IP`, `CLIENT_IP_PORT_PROTO`, `CLIENT_IP_PROTO`, `GENERATED_COOKIE`, `HEADER_FIELD`, `HTTP_COOKIE`, `STRONG_COOKIE_AFFINITY`.
  final pulumi.Input<String?>? sessionAffinity,

  /// Describes the HTTP cookie used for stateful session affinity. This field is applicable and required if the sessionAffinity is set to STRONG_COOKIE_AFFINITY.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceStrongSessionAffinityCookie?>?
  strongSessionAffinityCookie,

  /// The backend service timeout has a different meaning depending on the type of load balancer.
  /// For more information see, [Backend service settings](https://cloud.google.com/compute/docs/reference/rest/v1/backendServices).
  /// The default is 30 seconds.
  /// The full range of timeout values allowed goes from 1 through 2,147,483,647 seconds.
  final pulumi.Input<int?>? timeoutSec,

  /// Configuration for Backend Authenticated TLS and mTLS. May only be specified when the backend protocol is SSL, HTTPS or HTTP2.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceTlsSettings?>? tlsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieTtlSec': ?affinityCookieTtlSec,
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceBackend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceBackend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cdnPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceCdnPolicy,
            Map<String, dynamic>
          >(cdnPolicy, (value) => value.toMap()),
      'circuitBreakers':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceCircuitBreakers,
            Map<String, dynamic>
          >(circuitBreakers, (value) => value.toMap()),
      'compressionMode': ?compressionMode,
      'connectionDrainingTimeoutSec': ?connectionDrainingTimeoutSec,
      'consistentHash':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceConsistentHash,
            Map<String, dynamic>
          >(consistentHash, (value) => value.toMap()),
      'creationTimestamp': ?creationTimestamp,
      'customMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceCustomMetric>,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceCustomMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customRequestHeaders': ?customRequestHeaders,
      'customResponseHeaders': ?customResponseHeaders,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dynamicForwarding':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceDynamicForwarding,
            Map<String, dynamic>
          >(dynamicForwarding, (value) => value.toMap()),
      'edgeSecurityPolicy': ?edgeSecurityPolicy,
      'enableCdn': ?enableCdn,
      'externalManagedMigrationState': ?externalManagedMigrationState,
      'externalManagedMigrationTestingPercentage':
          ?externalManagedMigrationTestingPercentage,
      'fingerprint': ?fingerprint,
      'generatedId': ?generatedId,
      'healthChecks': ?healthChecks,
      'iap':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceIap,
            Map<String, dynamic>
          >(iap, (value) => value.toMap()),
      'ipAddressSelectionPolicy': ?ipAddressSelectionPolicy,
      'loadBalancingScheme': ?loadBalancingScheme,
      'localityLbPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceLocalityLbPolicy>,
            List<Map<String, dynamic>>
          >(
            localityLbPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceLocalityLbPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localityLbPolicy': ?localityLbPolicy,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'maxStreamDuration':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceMaxStreamDuration,
            Map<String, dynamic>
          >(maxStreamDuration, (value) => value.toMap()),
      'name': ?name,
      'networkPassThroughLbTrafficPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceNetworkPassThroughLbTrafficPolicy,
            Map<String, dynamic>
          >(networkPassThroughLbTrafficPolicy, (value) => value.toMap()),
      'outlierDetection':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceOutlierDetection,
            Map<String, dynamic>
          >(outlierDetection, (value) => value.toMap()),
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'portName': ?portName,
      'project': ?project,
      'protocol': ?protocol,
      'securityPolicy': ?securityPolicy,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceSecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'selfLink': ?selfLink,
      'serviceLbPolicy': ?serviceLbPolicy,
      'sessionAffinity': ?sessionAffinity,
      'strongSessionAffinityCookie':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceStrongSessionAffinityCookie,
            Map<String, dynamic>
          >(strongSessionAffinityCookie, (value) => value.toMap()),
      'timeoutSec': ?timeoutSec,
      'tlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceTlsSettings,
            Map<String, dynamic>
          >(tlsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityCookieTtlSec: pulumi.decodeOptionalInput(
        map['affinityCookieTtlSec'],
        pulumi.decodeInt,
      ),
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, BackendServiceBackend.fromMap),
      ),
      cdnPolicy: pulumi.decodeOptionalObjectInput(
        map['cdnPolicy'],
        BackendServiceCdnPolicy.fromMap,
      ),
      circuitBreakers: pulumi.decodeOptionalObjectInput(
        map['circuitBreakers'],
        BackendServiceCircuitBreakers.fromMap,
      ),
      compressionMode: pulumi.decodeOptionalInput(
        map['compressionMode'],
        pulumi.decodeString,
      ),
      connectionDrainingTimeoutSec: pulumi.decodeOptionalInput(
        map['connectionDrainingTimeoutSec'],
        pulumi.decodeInt,
      ),
      consistentHash: pulumi.decodeOptionalObjectInput(
        map['consistentHash'],
        BackendServiceConsistentHash.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      customMetrics: pulumi.decodeOptionalInput(
        map['customMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, BackendServiceCustomMetric.fromMap),
      ),
      customRequestHeaders: pulumi.decodeOptionalInput(
        map['customRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customResponseHeaders: pulumi.decodeOptionalInput(
        map['customResponseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dynamicForwarding: pulumi.decodeOptionalObjectInput(
        map['dynamicForwarding'],
        BackendServiceDynamicForwarding.fromMap,
      ),
      edgeSecurityPolicy: pulumi.decodeOptionalInput(
        map['edgeSecurityPolicy'],
        pulumi.decodeString,
      ),
      enableCdn: pulumi.decodeOptionalInput(
        map['enableCdn'],
        pulumi.decodeBool,
      ),
      externalManagedMigrationState: pulumi.decodeOptionalInput(
        map['externalManagedMigrationState'],
        pulumi.decodeString,
      ),
      externalManagedMigrationTestingPercentage: pulumi.decodeOptionalInput(
        map['externalManagedMigrationTestingPercentage'],
        pulumi.decodeNumber,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      generatedId: pulumi.decodeOptionalInput(
        map['generatedId'],
        pulumi.decodeInt,
      ),
      healthChecks: pulumi.decodeOptionalInput(
        map['healthChecks'],
        pulumi.decodeString,
      ),
      iap: pulumi.decodeOptionalObjectInput(
        map['iap'],
        BackendServiceIap.fromMap,
      ),
      ipAddressSelectionPolicy: pulumi.decodeOptionalInput(
        map['ipAddressSelectionPolicy'],
        pulumi.decodeString,
      ),
      loadBalancingScheme: pulumi.decodeOptionalInput(
        map['loadBalancingScheme'],
        pulumi.decodeString,
      ),
      localityLbPolicies: pulumi.decodeOptionalInput(
        map['localityLbPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendServiceLocalityLbPolicy.fromMap,
        ),
      ),
      localityLbPolicy: pulumi.decodeOptionalInput(
        map['localityLbPolicy'],
        pulumi.decodeString,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        BackendServiceLogConfig.fromMap,
      ),
      maxStreamDuration: pulumi.decodeOptionalObjectInput(
        map['maxStreamDuration'],
        BackendServiceMaxStreamDuration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkPassThroughLbTrafficPolicy: pulumi.decodeOptionalObjectInput(
        map['networkPassThroughLbTrafficPolicy'],
        BackendServiceNetworkPassThroughLbTrafficPolicy.fromMap,
      ),
      outlierDetection: pulumi.decodeOptionalObjectInput(
        map['outlierDetection'],
        BackendServiceOutlierDetection.fromMap,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        BackendServiceParams.fromMap,
      ),
      portName: pulumi.decodeOptionalInput(
        map['portName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeOptionalInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        BackendServiceSecuritySettings.fromMap,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      serviceLbPolicy: pulumi.decodeOptionalInput(
        map['serviceLbPolicy'],
        pulumi.decodeString,
      ),
      sessionAffinity: pulumi.decodeOptionalInput(
        map['sessionAffinity'],
        pulumi.decodeString,
      ),
      strongSessionAffinityCookie: pulumi.decodeOptionalObjectInput(
        map['strongSessionAffinityCookie'],
        BackendServiceStrongSessionAffinityCookie.fromMap,
      ),
      timeoutSec: pulumi.decodeOptionalInput(
        map['timeoutSec'],
        pulumi.decodeInt,
      ),
      tlsSettings: pulumi.decodeOptionalObjectInput(
        map['tlsSettings'],
        BackendServiceTlsSettings.fromMap,
      ),
    );
  }
}
