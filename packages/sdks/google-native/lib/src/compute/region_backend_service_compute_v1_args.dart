// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_compute_v1.dart';
import 'backend_service_cdn_policy_compute_v1.dart';
import 'backend_service_connection_tracking_policy_compute_v1.dart';
import 'backend_service_failover_policy_compute_v1.dart';
import 'backend_service_iapcompute_v1.dart';
import 'backend_service_locality_load_balancing_policy_config_compute_v1.dart';
import 'backend_service_log_config_compute_v1.dart';
import 'backend_service_used_by_compute_v1.dart';
import 'circuit_breakers_compute_v1.dart';
import 'connection_draining_compute_v1.dart';
import 'consistent_hash_load_balancer_settings_compute_v1.dart';
import 'duration_compute_v1.dart';
import 'outlier_detection_compute_v1.dart';
import 'region_backend_service_compression_mode_compute_v1.dart';
import 'region_backend_service_load_balancing_scheme_compute_v1.dart';
import 'region_backend_service_locality_lb_policy_compute_v1.dart';
import 'region_backend_service_protocol_compute_v1.dart';
import 'region_backend_service_session_affinity_compute_v1.dart';
import 'security_settings_compute_v1.dart';
import 'subsetting_compute_v1.dart';

/// {@template pulumi_compute_v1_region_backend_service_compute_v1_args_doc}
/// The set of arguments for RegionBackendService.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_region_backend_service_compute_v1_args_doc}
class const RegionBackendServiceComputeV1Args({
  /// Lifetime of cookies in seconds. This setting is applicable to external and internal HTTP(S) load balancers and Traffic Director and requires GENERATED_COOKIE or HTTP_COOKIE session affinity. If set to 0, the cookie is non-persistent and lasts only until the end of the browser session (or equivalent). The maximum allowed value is two weeks (1,209,600). Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<int?>? affinityCookieTtlSec,

  /// The list of backends that serve this BackendService.
  final pulumi.Input<List<BackendComputeV1>?>? backends,

  /// Cloud CDN configuration for this BackendService. Only available for specified load balancer types.
  final pulumi.Input<BackendServiceCdnPolicyComputeV1?>? cdnPolicy,
  final pulumi.Input<CircuitBreakersComputeV1?>? circuitBreakers,

  /// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
  final pulumi.Input<RegionBackendServiceCompressionModeComputeV1?>?
  compressionMode,
  final pulumi.Input<ConnectionDrainingComputeV1?>? connectionDraining,

  /// Connection Tracking configuration for this BackendService. Connection tracking policy settings are only available for Network Load Balancing and Internal TCP/UDP Load Balancing.
  final pulumi.Input<BackendServiceConnectionTrackingPolicyComputeV1?>?
  connectionTrackingPolicy,

  /// Consistent Hash-based load balancing can be used to provide soft session affinity based on HTTP headers, cookies or other properties. This load balancing policy is applicable only for HTTP connections. The affinity to a particular destination host will be lost when one or more hosts are added/removed from the destination service. This field specifies parameters that control consistent hashing. This field is only applicable when localityLbPolicy is set to MAGLEV or RING_HASH. This field is applicable to either: - A regional backend service with the service_protocol set to HTTP, HTTPS, or HTTP2, and load_balancing_scheme set to INTERNAL_MANAGED. - A global backend service with the load_balancing_scheme set to INTERNAL_SELF_MANAGED.
  final pulumi.Input<ConsistentHashLoadBalancerSettingsComputeV1?>?
  consistentHash,

  /// Headers that the load balancer adds to proxied requests. See [Creating custom headers](https://cloud.google.com/load-balancing/docs/custom-headers).
  final pulumi.Input<List<String>?>? customRequestHeaders,

  /// Headers that the load balancer adds to proxied responses. See [Creating custom headers](https://cloud.google.com/load-balancing/docs/custom-headers).
  final pulumi.Input<List<String>?>? customResponseHeaders,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// If true, enables Cloud CDN for the backend service of an external HTTP(S) load balancer.
  final pulumi.Input<bool?>? enableCDN,

  /// Requires at least one backend instance group to be defined as a backup (failover) backend. For load balancers that have configurable failover: [Internal TCP/UDP Load Balancing](https://cloud.google.com/load-balancing/docs/internal/failover-overview) and [external TCP/UDP Load Balancing](https://cloud.google.com/load-balancing/docs/network/networklb-failover-overview).
  final pulumi.Input<BackendServiceFailoverPolicyComputeV1?>? failoverPolicy,

  /// The list of URLs to the healthChecks, httpHealthChecks (legacy), or httpsHealthChecks (legacy) resource for health checking this backend service. Not all backend services support legacy health checks. See Load balancer guide. Currently, at most one health check can be specified for each backend service. Backend services with instance group or zonal NEG backends must have a health check. Backend services with internet or serverless NEG backends must not have a health check.
  final pulumi.Input<List<String>?>? healthChecks,

  /// The configurations for Identity-Aware Proxy on this resource. Not available for Internal TCP/UDP Load Balancing and Network Load Balancing.
  final pulumi.Input<BackendServiceIAPComputeV1?>? iap,

  /// Specifies the load balancer type. A backend service created for one type of load balancer cannot be used with another. For more information, refer to Choosing a load balancer.
  final pulumi.Input<RegionBackendServiceLoadBalancingSchemeComputeV1?>?
  loadBalancingScheme,

  /// A list of locality load-balancing policies to be used in order of preference. When you use localityLbPolicies, you must set at least one value for either the localityLbPolicies[].policy or the localityLbPolicies[].customPolicy field. localityLbPolicies overrides any value set in the localityLbPolicy field. For an example of how to use this field, see Define a list of preferred policies. Caution: This field and its children are intended for use in a service mesh that includes gRPC clients only. Envoy proxies can't use backend services that have this configuration.
  final pulumi.Input<
    List<BackendServiceLocalityLoadBalancingPolicyConfigComputeV1>?
  >?
  localityLbPolicies,

  /// The load balancing algorithm used within the scope of the locality. The possible values are: - ROUND_ROBIN: This is a simple policy in which each healthy backend is selected in round robin order. This is the default. - LEAST_REQUEST: An O(1) algorithm which selects two random healthy hosts and picks the host which has fewer active requests. - RING_HASH: The ring/modulo hash load balancer implements consistent hashing to backends. The algorithm has the property that the addition/removal of a host from a set of N hosts only affects 1/N of the requests. - RANDOM: The load balancer selects a random healthy host. - ORIGINAL_DESTINATION: Backend host is selected based on the client connection metadata, i.e., connections are opened to the same address as the destination address of the incoming connection before the connection was redirected to the load balancer. - MAGLEV: used as a drop in replacement for the ring hash load balancer. Maglev is not as stable as ring hash but has faster table lookup build times and host selection times. For more information about Maglev, see https://ai.google/research/pubs/pub44824 This field is applicable to either: - A regional backend service with the service_protocol set to HTTP, HTTPS, or HTTP2, and load_balancing_scheme set to INTERNAL_MANAGED. - A global backend service with the load_balancing_scheme set to INTERNAL_SELF_MANAGED, INTERNAL_MANAGED, or EXTERNAL_MANAGED. If sessionAffinity is not NONE, and this field is not set to MAGLEV or RING_HASH, session affinity settings will not take effect. Only ROUND_ROBIN and RING_HASH are supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<RegionBackendServiceLocalityLbPolicyComputeV1?>?
  localityLbPolicy,

  /// This field denotes the logging options for the load balancer traffic served by this backend service. If logging is enabled, logs will be exported to Stackdriver.
  final pulumi.Input<BackendServiceLogConfigComputeV1?>? logConfig,

  /// Specifies the default maximum duration (timeout) for streams to this service. Duration is computed from the beginning of the stream until the response has been completely processed, including all retries. A stream that does not complete in this duration is closed. If not specified, there will be no timeout limit, i.e. the maximum duration is infinite. This value can be overridden in the PathMatcher configuration of the UrlMap that references this backend service. This field is only allowed when the loadBalancingScheme of the backend service is INTERNAL_SELF_MANAGED.
  final pulumi.Input<DurationComputeV1?>? maxStreamDuration,

  /// Deployment metadata associated with the resource to be set by a GKE hub controller and read by the backend RCTH
  final pulumi.Input<Map<String, String>?>? metadatas,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The URL of the network to which this backend service belongs. This field can only be specified when the load balancing scheme is set to INTERNAL.
  final pulumi.Input<String?>? network,

  /// Settings controlling the ejection of unhealthy backend endpoints from the load balancing pool of each individual proxy instance that processes the traffic for the given backend service. If not set, this feature is considered disabled. Results of the outlier detection algorithm (ejection of endpoints from the load balancing pool and returning them back to the pool) are executed independently by each proxy instance of the load balancer. In most cases, more than one proxy instance handles the traffic received by a backend service. Thus, it is possible that an unhealthy endpoint is detected and ejected by only some of the proxies, and while this happens, other proxies may continue to send requests to the same unhealthy endpoint until they detect and eject the unhealthy endpoint. Applicable backend endpoints can be: - VM instances in an Instance Group - Endpoints in a Zonal NEG (GCE_VM_IP, GCE_VM_IP_PORT) - Endpoints in a Hybrid Connectivity NEG (NON_GCP_PRIVATE_IP_PORT) - Serverless NEGs, that resolve to Cloud Run, App Engine, or Cloud Functions Services - Private Service Connect NEGs, that resolve to Google-managed regional API endpoints or managed services published using Private Service Connect Applicable backend service types can be: - A global backend service with the loadBalancingScheme set to INTERNAL_SELF_MANAGED or EXTERNAL_MANAGED. - A regional backend service with the serviceProtocol set to HTTP, HTTPS, or HTTP2, and loadBalancingScheme set to INTERNAL_MANAGED or EXTERNAL_MANAGED. Not supported for Serverless NEGs. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true.
  final pulumi.Input<OutlierDetectionComputeV1?>? outlierDetection,

  /// Deprecated in favor of portName. The TCP port to connect on the backend. The default value is 80. For Internal TCP/UDP Load Balancing and Network Load Balancing, omit port.
  final pulumi.Input<int?>? port,

  /// A named port on a backend instance group representing the port for communication to the backend VMs in that group. The named port must be [defined on each backend instance group](https://cloud.google.com/load-balancing/docs/backend-service#named_ports). This parameter has no meaning if the backends are NEGs. For Internal TCP/UDP Load Balancing and Network Load Balancing, omit port_name.
  final pulumi.Input<String?>? portName,
  final pulumi.Input<String?>? project,

  /// The protocol this BackendService uses to communicate with backends. Possible values are HTTP, HTTPS, HTTP2, TCP, SSL, UDP or GRPC. depending on the chosen load balancer or Traffic Director configuration. Refer to the documentation for the load balancers or for Traffic Director for more information. Must be set to GRPC when the backend service is referenced by a URL map that is bound to target gRPC proxy.
  final pulumi.Input<RegionBackendServiceProtocolComputeV1?>? protocol,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// This field specifies the security settings that apply to this backend service. This field is applicable to a global backend service with the load_balancing_scheme set to INTERNAL_SELF_MANAGED.
  final pulumi.Input<SecuritySettingsComputeV1?>? securitySettings,

  /// URLs of networkservices.ServiceBinding resources. Can only be set if load balancing scheme is INTERNAL_SELF_MANAGED. If set, lists of backends and health checks must be both empty.
  final pulumi.Input<List<String>?>? serviceBindings,

  /// Type of session affinity to use. The default is NONE. Only NONE and HEADER_FIELD are supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true. For more details, see: [Session Affinity](https://cloud.google.com/load-balancing/docs/backend-service#session_affinity).
  final pulumi.Input<RegionBackendServiceSessionAffinityComputeV1?>?
  sessionAffinity,
  final pulumi.Input<SubsettingComputeV1?>? subsetting,

  /// The backend service timeout has a different meaning depending on the type of load balancer. For more information see, Backend service settings. The default is 30 seconds. The full range of timeout values allowed goes from 1 through 2,147,483,647 seconds. This value can be overridden in the PathMatcher configuration of the UrlMap that references this backend service. Not supported when the backend service is referenced by a URL map that is bound to target gRPC proxy that has validateForProxyless field set to true. Instead, use maxStreamDuration.
  final pulumi.Input<int?>? timeoutSec,
  final pulumi.Input<List<BackendServiceUsedByComputeV1>?>? usedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieTtlSec': ?affinityCookieTtlSec,
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendComputeV1>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<BackendComputeV1, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'cdnPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceCdnPolicyComputeV1,
            Map<String, dynamic>
          >(cdnPolicy, (value) => value.toMap()),
      'circuitBreakers':
          ?pulumi.Input.mapOptionalInputValue<
            CircuitBreakersComputeV1,
            Map<String, dynamic>
          >(circuitBreakers, (value) => value.toMap()),
      'compressionMode':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceCompressionModeComputeV1,
            String
          >(compressionMode, (value) => value.wireValue),
      'connectionDraining':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionDrainingComputeV1,
            Map<String, dynamic>
          >(connectionDraining, (value) => value.toMap()),
      'connectionTrackingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceConnectionTrackingPolicyComputeV1,
            Map<String, dynamic>
          >(connectionTrackingPolicy, (value) => value.toMap()),
      'consistentHash':
          ?pulumi.Input.mapOptionalInputValue<
            ConsistentHashLoadBalancerSettingsComputeV1,
            Map<String, dynamic>
          >(consistentHash, (value) => value.toMap()),
      'customRequestHeaders': ?customRequestHeaders,
      'customResponseHeaders': ?customResponseHeaders,
      'description': ?description,
      'enableCDN': ?enableCDN,
      'failoverPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceFailoverPolicyComputeV1,
            Map<String, dynamic>
          >(failoverPolicy, (value) => value.toMap()),
      'healthChecks': ?healthChecks,
      'iap':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceIAPComputeV1,
            Map<String, dynamic>
          >(iap, (value) => value.toMap()),
      'loadBalancingScheme':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceLoadBalancingSchemeComputeV1,
            String
          >(loadBalancingScheme, (value) => value.wireValue),
      'localityLbPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceLocalityLoadBalancingPolicyConfigComputeV1>,
            List<Map<String, dynamic>>
          >(
            localityLbPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceLocalityLoadBalancingPolicyConfigComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localityLbPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceLocalityLbPolicyComputeV1,
            String
          >(localityLbPolicy, (value) => value.wireValue),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceLogConfigComputeV1,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'maxStreamDuration':
          ?pulumi.Input.mapOptionalInputValue<
            DurationComputeV1,
            Map<String, dynamic>
          >(maxStreamDuration, (value) => value.toMap()),
      'metadatas': ?metadatas,
      'name': ?name,
      'network': ?network,
      'outlierDetection':
          ?pulumi.Input.mapOptionalInputValue<
            OutlierDetectionComputeV1,
            Map<String, dynamic>
          >(outlierDetection, (value) => value.toMap()),
      'port': ?port,
      'portName': ?portName,
      'project': ?project,
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceProtocolComputeV1,
            String
          >(protocol, (value) => value.wireValue),
      'region': region,
      'requestId': ?requestId,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettingsComputeV1,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'serviceBindings': ?serviceBindings,
      'sessionAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceSessionAffinityComputeV1,
            String
          >(sessionAffinity, (value) => value.wireValue),
      'subsetting':
          ?pulumi.Input.mapOptionalInputValue<
            SubsettingComputeV1,
            Map<String, dynamic>
          >(subsetting, (value) => value.toMap()),
      'timeoutSec': ?timeoutSec,
      'usedBy':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceUsedByComputeV1>,
            List<Map<String, dynamic>>
          >(
            usedBy,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceUsedByComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        (value) => pulumi.decodeObjectList(value, BackendComputeV1.fromMap),
      ),
      cdnPolicy: pulumi.decodeOptionalObjectInput(
        map['cdnPolicy'],
        BackendServiceCdnPolicyComputeV1.fromMap,
      ),
      circuitBreakers: pulumi.decodeOptionalObjectInput(
        map['circuitBreakers'],
        CircuitBreakersComputeV1.fromMap,
      ),
      compressionMode: pulumi.decodeEnumOptionalInput(
        map['compressionMode'],
        RegionBackendServiceCompressionModeComputeV1.fromValue,
      ),
      connectionDraining: pulumi.decodeOptionalObjectInput(
        map['connectionDraining'],
        ConnectionDrainingComputeV1.fromMap,
      ),
      connectionTrackingPolicy: pulumi.decodeOptionalObjectInput(
        map['connectionTrackingPolicy'],
        BackendServiceConnectionTrackingPolicyComputeV1.fromMap,
      ),
      consistentHash: pulumi.decodeOptionalObjectInput(
        map['consistentHash'],
        ConsistentHashLoadBalancerSettingsComputeV1.fromMap,
      ),
      customRequestHeaders: pulumi.decodeOptionalInput(
        map['customRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customResponseHeaders: pulumi.decodeOptionalInput(
        map['customResponseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableCDN: pulumi.decodeOptionalInput(
        map['enableCDN'],
        pulumi.decodeBool,
      ),
      failoverPolicy: pulumi.decodeOptionalObjectInput(
        map['failoverPolicy'],
        BackendServiceFailoverPolicyComputeV1.fromMap,
      ),
      healthChecks: pulumi.decodeOptionalInput(
        map['healthChecks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iap: pulumi.decodeOptionalObjectInput(
        map['iap'],
        BackendServiceIAPComputeV1.fromMap,
      ),
      loadBalancingScheme: pulumi.decodeEnumOptionalInput(
        map['loadBalancingScheme'],
        RegionBackendServiceLoadBalancingSchemeComputeV1.fromValue,
      ),
      localityLbPolicies: pulumi.decodeOptionalInput(
        map['localityLbPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendServiceLocalityLoadBalancingPolicyConfigComputeV1.fromMap,
        ),
      ),
      localityLbPolicy: pulumi.decodeEnumOptionalInput(
        map['localityLbPolicy'],
        RegionBackendServiceLocalityLbPolicyComputeV1.fromValue,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        BackendServiceLogConfigComputeV1.fromMap,
      ),
      maxStreamDuration: pulumi.decodeOptionalObjectInput(
        map['maxStreamDuration'],
        DurationComputeV1.fromMap,
      ),
      metadatas: pulumi.decodeOptionalInput(
        map['metadatas'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      outlierDetection: pulumi.decodeOptionalObjectInput(
        map['outlierDetection'],
        OutlierDetectionComputeV1.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      portName: pulumi.decodeOptionalInput(
        map['portName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeEnumOptionalInput(
        map['protocol'],
        RegionBackendServiceProtocolComputeV1.fromValue,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        SecuritySettingsComputeV1.fromMap,
      ),
      serviceBindings: pulumi.decodeOptionalInput(
        map['serviceBindings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionAffinity: pulumi.decodeEnumOptionalInput(
        map['sessionAffinity'],
        RegionBackendServiceSessionAffinityComputeV1.fromValue,
      ),
      subsetting: pulumi.decodeOptionalObjectInput(
        map['subsetting'],
        SubsettingComputeV1.fromMap,
      ),
      timeoutSec: pulumi.decodeOptionalInput(
        map['timeoutSec'],
        pulumi.decodeInt,
      ),
      usedBy: pulumi.decodeOptionalInput(
        map['usedBy'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendServiceUsedByComputeV1.fromMap,
        ),
      ),
    );
  }
}
