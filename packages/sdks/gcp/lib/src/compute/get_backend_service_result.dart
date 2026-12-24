// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_service_backend.dart';
import 'get_backend_service_cdn_policy.dart';
import 'get_backend_service_circuit_breaker.dart';
import 'get_backend_service_consistent_hash.dart';
import 'get_backend_service_custom_metric.dart';
import 'get_backend_service_dynamic_forwarding.dart';
import 'get_backend_service_iap.dart';
import 'get_backend_service_locality_lb_policy.dart';
import 'get_backend_service_log_config.dart';
import 'get_backend_service_max_stream_duration.dart';
import 'get_backend_service_network_pass_through_lb_traffic_policy.dart';
import 'get_backend_service_outlier_detection.dart';
import 'get_backend_service_param.dart';
import 'get_backend_service_security_setting.dart';
import 'get_backend_service_strong_session_affinity_cooky.dart';
import 'get_backend_service_tls_setting.dart';

/// Result data returned by getBackendService.
class const GetBackendServiceResult({
  final int? affinityCookieTtlSec,

  /// The set of backends that serve this Backend Service.
  final List<GetBackendServiceBackend>? backends,
  final List<GetBackendServiceCdnPolicy>? cdnPolicies,
  final List<GetBackendServiceCircuitBreaker>? circuitBreakers,
  final String? compressionMode,

  /// Time for which instance will be drained (not accept new connections, but still work to finish started ones).
  final int? connectionDrainingTimeoutSec,
  final List<GetBackendServiceConsistentHash>? consistentHash,
  final String? creationTimestamp,
  final List<GetBackendServiceCustomMetric>? customMetrics,
  final List<String>? customRequestHeaders,
  final List<String>? customResponseHeaders,
  final String? deletionPolicy,

  /// Textual description for the Backend Service.
  final String? description,
  final List<GetBackendServiceDynamicForwarding>? dynamicForwardings,
  final String? edgeSecurityPolicy,

  /// Whether or not Cloud CDN is enabled on the Backend Service.
  final bool? enableCdn,
  final String? externalManagedMigrationState,
  final double? externalManagedMigrationTestingPercentage,

  /// The fingerprint of the Backend Service.
  final String? fingerprint,

  /// The unique identifier for the resource. This identifier is defined by the server.
  final int? generatedId,

  /// The set of HTTP/HTTPS health checks used by the Backend Service.
  final List<String>? healthChecks,
  final List<GetBackendServiceIap>? iaps,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddressSelectionPolicy,
  final String? loadBalancingScheme,
  final List<GetBackendServiceLocalityLbPolicy>? localityLbPolicies,
  final String? localityLbPolicy,
  final List<GetBackendServiceLogConfig>? logConfigs,
  final List<GetBackendServiceMaxStreamDuration>? maxStreamDurations,
  final String? name,
  final List<GetBackendServiceNetworkPassThroughLbTrafficPolicy>?
  networkPassThroughLbTrafficPolicies,
  final List<GetBackendServiceOutlierDetection>? outlierDetections,
  final List<GetBackendServiceParam>? params,

  /// The name of a service that has been added to an instance group in this backend.
  final String? portName,
  final String? project,

  /// The protocol for incoming requests.
  final String? protocol,
  final String? securityPolicy,
  final List<GetBackendServiceSecuritySetting>? securitySettings,

  /// The URI of the Backend Service.
  final String? selfLink,
  final String? serviceLbPolicy,

  /// The Backend Service session stickiness configuration.
  final String? sessionAffinity,
  final List<GetBackendServiceStrongSessionAffinityCooky>?
  strongSessionAffinityCookies,

  /// The number of seconds to wait for a backend to respond to a request before considering the request failed.
  final int? timeoutSec,
  final List<GetBackendServiceTlsSetting>? tlsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieTtlSec': ?affinityCookieTtlSec,
      'backends': ?switch (backends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceBackend,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cdnPolicies': ?switch (cdnPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceCdnPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'circuitBreakers': ?switch (circuitBreakers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceCircuitBreaker,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'compressionMode': ?compressionMode,
      'connectionDrainingTimeoutSec': ?connectionDrainingTimeoutSec,
      'consistentHash': ?switch (consistentHash) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceConsistentHash,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creationTimestamp': ?creationTimestamp,
      'customMetrics': ?switch (customMetrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceCustomMetric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customRequestHeaders': ?customRequestHeaders,
      'customResponseHeaders': ?customResponseHeaders,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dynamicForwardings': ?switch (dynamicForwardings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceDynamicForwarding,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'edgeSecurityPolicy': ?edgeSecurityPolicy,
      'enableCdn': ?enableCdn,
      'externalManagedMigrationState': ?externalManagedMigrationState,
      'externalManagedMigrationTestingPercentage':
          ?externalManagedMigrationTestingPercentage,
      'fingerprint': ?fingerprint,
      'generatedId': ?generatedId,
      'healthChecks': ?healthChecks,
      'iaps': ?switch (iaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBackendServiceIap, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipAddressSelectionPolicy': ?ipAddressSelectionPolicy,
      'loadBalancingScheme': ?loadBalancingScheme,
      'localityLbPolicies': ?switch (localityLbPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceLocalityLbPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'localityLbPolicy': ?localityLbPolicy,
      'logConfigs': ?switch (logConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceLogConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maxStreamDurations': ?switch (maxStreamDurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceMaxStreamDuration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkPassThroughLbTrafficPolicies':
          ?switch (networkPassThroughLbTrafficPolicies) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetBackendServiceNetworkPassThroughLbTrafficPolicy,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'outlierDetections': ?switch (outlierDetections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceOutlierDetection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBackendServiceParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'portName': ?portName,
      'project': ?project,
      'protocol': ?protocol,
      'securityPolicy': ?securityPolicy,
      'securitySettings': ?switch (securitySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceSecuritySetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'serviceLbPolicy': ?serviceLbPolicy,
      'sessionAffinity': ?sessionAffinity,
      'strongSessionAffinityCookies': ?switch (strongSessionAffinityCookies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceStrongSessionAffinityCooky,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'timeoutSec': ?timeoutSec,
      'tlsSettings': ?switch (tlsSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendServiceTlsSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityCookieTtlSec: pulumi.decodeOptional(
        map['affinityCookieTtlSec'],
        pulumi.decodeInt,
      ),
      backends: pulumi.decodeOptional(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendServiceBackend.fromMap),
      ),
      cdnPolicies: pulumi.decodeOptional(
        map['cdnPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendServiceCdnPolicy.fromMap),
      ),
      circuitBreakers: pulumi.decodeOptional(
        map['circuitBreakers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceCircuitBreaker.fromMap,
        ),
      ),
      compressionMode: pulumi.decodeOptional(
        map['compressionMode'],
        pulumi.decodeString,
      ),
      connectionDrainingTimeoutSec: pulumi.decodeOptional(
        map['connectionDrainingTimeoutSec'],
        pulumi.decodeInt,
      ),
      consistentHash: pulumi.decodeOptional(
        map['consistentHash'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceConsistentHash.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      customMetrics: pulumi.decodeOptional(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceCustomMetric.fromMap,
        ),
      ),
      customRequestHeaders: pulumi.decodeOptional(
        map['customRequestHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customResponseHeaders: pulumi.decodeOptional(
        map['customResponseHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dynamicForwardings: pulumi.decodeOptional(
        map['dynamicForwardings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceDynamicForwarding.fromMap,
        ),
      ),
      edgeSecurityPolicy: pulumi.decodeOptional(
        map['edgeSecurityPolicy'],
        pulumi.decodeString,
      ),
      enableCdn: pulumi.decodeOptional(map['enableCdn'], pulumi.decodeBool),
      externalManagedMigrationState: pulumi.decodeOptional(
        map['externalManagedMigrationState'],
        pulumi.decodeString,
      ),
      externalManagedMigrationTestingPercentage: pulumi.decodeOptional(
        map['externalManagedMigrationTestingPercentage'],
        pulumi.decodeNumber,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      generatedId: pulumi.decodeOptional(map['generatedId'], pulumi.decodeInt),
      healthChecks: pulumi.decodeOptional(
        map['healthChecks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iaps: pulumi.decodeOptional(
        map['iaps'],
        (value) => pulumi.decodeObjectList(value, GetBackendServiceIap.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddressSelectionPolicy: pulumi.decodeOptional(
        map['ipAddressSelectionPolicy'],
        pulumi.decodeString,
      ),
      loadBalancingScheme: pulumi.decodeOptional(
        map['loadBalancingScheme'],
        pulumi.decodeString,
      ),
      localityLbPolicies: pulumi.decodeOptional(
        map['localityLbPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceLocalityLbPolicy.fromMap,
        ),
      ),
      localityLbPolicy: pulumi.decodeOptional(
        map['localityLbPolicy'],
        pulumi.decodeString,
      ),
      logConfigs: pulumi.decodeOptional(
        map['logConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendServiceLogConfig.fromMap),
      ),
      maxStreamDurations: pulumi.decodeOptional(
        map['maxStreamDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceMaxStreamDuration.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkPassThroughLbTrafficPolicies: pulumi.decodeOptional(
        map['networkPassThroughLbTrafficPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceNetworkPassThroughLbTrafficPolicy.fromMap,
        ),
      ),
      outlierDetections: pulumi.decodeOptional(
        map['outlierDetections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceOutlierDetection.fromMap,
        ),
      ),
      params: pulumi.decodeOptional(
        map['params'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendServiceParam.fromMap),
      ),
      portName: pulumi.decodeOptional(map['portName'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      securityPolicy: pulumi.decodeOptional(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptional(
        map['securitySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceSecuritySetting.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceLbPolicy: pulumi.decodeOptional(
        map['serviceLbPolicy'],
        pulumi.decodeString,
      ),
      sessionAffinity: pulumi.decodeOptional(
        map['sessionAffinity'],
        pulumi.decodeString,
      ),
      strongSessionAffinityCookies: pulumi.decodeOptional(
        map['strongSessionAffinityCookies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceStrongSessionAffinityCooky.fromMap,
        ),
      ),
      timeoutSec: pulumi.decodeOptional(map['timeoutSec'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeOptional(
        map['tlsSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackendServiceTlsSetting.fromMap),
      ),
    );
  }
}
