// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_backend.dart';
import 'get_region_backend_service_cdn_policy.dart';
import 'get_region_backend_service_circuit_breaker.dart';
import 'get_region_backend_service_connection_tracking_policy.dart';
import 'get_region_backend_service_consistent_hash.dart';
import 'get_region_backend_service_custom_metric.dart';
import 'get_region_backend_service_dynamic_forwarding.dart';
import 'get_region_backend_service_failover_policy.dart';
import 'get_region_backend_service_ha_policy.dart';
import 'get_region_backend_service_iap.dart';
import 'get_region_backend_service_log_config.dart';
import 'get_region_backend_service_network_pass_through_lb_traffic_policy.dart';
import 'get_region_backend_service_outlier_detection.dart';
import 'get_region_backend_service_param.dart';
import 'get_region_backend_service_strong_session_affinity_cooky.dart';
import 'get_region_backend_service_subsetting.dart';
import 'get_region_backend_service_tls_setting.dart';

/// Result data returned by getRegionBackendService.
class const GetRegionBackendServiceResult({
  final int? affinityCookieTtlSec,
  final List<GetRegionBackendServiceBackend>? backends,
  final List<GetRegionBackendServiceCdnPolicy>? cdnPolicies,
  final List<GetRegionBackendServiceCircuitBreaker>? circuitBreakers,
  final int? connectionDrainingTimeoutSec,
  final List<GetRegionBackendServiceConnectionTrackingPolicy>?
  connectionTrackingPolicies,
  final List<GetRegionBackendServiceConsistentHash>? consistentHashes,
  final String? creationTimestamp,
  final List<GetRegionBackendServiceCustomMetric>? customMetrics,
  final String? deletionPolicy,
  final String? description,
  final List<GetRegionBackendServiceDynamicForwarding>? dynamicForwardings,
  final bool? enableCdn,
  final List<GetRegionBackendServiceFailoverPolicy>? failoverPolicies,
  final String? fingerprint,
  final int? generatedId,
  final List<GetRegionBackendServiceHaPolicy>? haPolicies,
  final List<String>? healthChecks,
  final List<GetRegionBackendServiceIap>? iaps,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddressSelectionPolicy,
  final String? loadBalancingScheme,
  final String? localityLbPolicy,
  final List<GetRegionBackendServiceLogConfig>? logConfigs,
  final String? name,
  final String? network,
  final List<GetRegionBackendServiceNetworkPassThroughLbTrafficPolicy>?
  networkPassThroughLbTrafficPolicies,
  final List<GetRegionBackendServiceOutlierDetection>? outlierDetections,
  final List<GetRegionBackendServiceParam>? params,
  final String? portName,
  final String? project,
  final String? protocol,
  final String? region,
  final String? securityPolicy,
  final String? selfLink,
  final String? serviceLbPolicy,
  final String? sessionAffinity,
  final List<GetRegionBackendServiceStrongSessionAffinityCooky>?
  strongSessionAffinityCookies,
  final List<GetRegionBackendServiceSubsetting>? subsettings,
  final int? timeoutSec,
  final List<GetRegionBackendServiceTlsSetting>? tlsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieTtlSec': ?affinityCookieTtlSec,
      'backends': ?switch (backends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceBackend,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cdnPolicies': ?switch (cdnPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceCdnPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'circuitBreakers': ?switch (circuitBreakers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceCircuitBreaker,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionDrainingTimeoutSec': ?connectionDrainingTimeoutSec,
      'connectionTrackingPolicies': ?switch (connectionTrackingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceConnectionTrackingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consistentHashes': ?switch (consistentHashes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceConsistentHash,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creationTimestamp': ?creationTimestamp,
      'customMetrics': ?switch (customMetrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceCustomMetric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dynamicForwardings': ?switch (dynamicForwardings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceDynamicForwarding,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enableCdn': ?enableCdn,
      'failoverPolicies': ?switch (failoverPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceFailoverPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fingerprint': ?fingerprint,
      'generatedId': ?generatedId,
      'haPolicies': ?switch (haPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceHaPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthChecks': ?healthChecks,
      'iaps': ?switch (iaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceIap,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipAddressSelectionPolicy': ?ipAddressSelectionPolicy,
      'loadBalancingScheme': ?loadBalancingScheme,
      'localityLbPolicy': ?localityLbPolicy,
      'logConfigs': ?switch (logConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceLogConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'network': ?network,
      'networkPassThroughLbTrafficPolicies':
          ?switch (networkPassThroughLbTrafficPolicies) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetRegionBackendServiceNetworkPassThroughLbTrafficPolicy,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'outlierDetections': ?switch (outlierDetections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceOutlierDetection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceParam,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'portName': ?portName,
      'project': ?project,
      'protocol': ?protocol,
      'region': ?region,
      'securityPolicy': ?securityPolicy,
      'selfLink': ?selfLink,
      'serviceLbPolicy': ?serviceLbPolicy,
      'sessionAffinity': ?sessionAffinity,
      'strongSessionAffinityCookies': ?switch (strongSessionAffinityCookies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceStrongSessionAffinityCooky,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subsettings': ?switch (subsettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceSubsetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'timeoutSec': ?timeoutSec,
      'tlsSettings': ?switch (tlsSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionBackendServiceTlsSetting,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceBackend.fromMap,
        ),
      ),
      cdnPolicies: pulumi.decodeOptional(
        map['cdnPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceCdnPolicy.fromMap,
        ),
      ),
      circuitBreakers: pulumi.decodeOptional(
        map['circuitBreakers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceCircuitBreaker.fromMap,
        ),
      ),
      connectionDrainingTimeoutSec: pulumi.decodeOptional(
        map['connectionDrainingTimeoutSec'],
        pulumi.decodeInt,
      ),
      connectionTrackingPolicies: pulumi.decodeOptional(
        map['connectionTrackingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceConnectionTrackingPolicy.fromMap,
        ),
      ),
      consistentHashes: pulumi.decodeOptional(
        map['consistentHashes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceConsistentHash.fromMap,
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
          GetRegionBackendServiceCustomMetric.fromMap,
        ),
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
          GetRegionBackendServiceDynamicForwarding.fromMap,
        ),
      ),
      enableCdn: pulumi.decodeOptional(map['enableCdn'], pulumi.decodeBool),
      failoverPolicies: pulumi.decodeOptional(
        map['failoverPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceFailoverPolicy.fromMap,
        ),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      generatedId: pulumi.decodeOptional(map['generatedId'], pulumi.decodeInt),
      haPolicies: pulumi.decodeOptional(
        map['haPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceHaPolicy.fromMap,
        ),
      ),
      healthChecks: pulumi.decodeOptional(
        map['healthChecks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iaps: pulumi.decodeOptional(
        map['iaps'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionBackendServiceIap.fromMap),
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
      localityLbPolicy: pulumi.decodeOptional(
        map['localityLbPolicy'],
        pulumi.decodeString,
      ),
      logConfigs: pulumi.decodeOptional(
        map['logConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceLogConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkPassThroughLbTrafficPolicies: pulumi.decodeOptional(
        map['networkPassThroughLbTrafficPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceNetworkPassThroughLbTrafficPolicy.fromMap,
        ),
      ),
      outlierDetections: pulumi.decodeOptional(
        map['outlierDetections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceOutlierDetection.fromMap,
        ),
      ),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceParam.fromMap,
        ),
      ),
      portName: pulumi.decodeOptional(map['portName'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityPolicy: pulumi.decodeOptional(
        map['securityPolicy'],
        pulumi.decodeString,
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
          GetRegionBackendServiceStrongSessionAffinityCooky.fromMap,
        ),
      ),
      subsettings: pulumi.decodeOptional(
        map['subsettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceSubsetting.fromMap,
        ),
      ),
      timeoutSec: pulumi.decodeOptional(map['timeoutSec'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeOptional(
        map['tlsSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceTlsSetting.fromMap,
        ),
      ),
    );
  }
}
