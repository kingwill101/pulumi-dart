// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_probe_parameters_response.dart';
import 'resource_reference_response.dart';
import 'response_based_origin_error_detection_parameters_response.dart';
import 'system_data_response.dart';

/// Result data returned by getOriginGroup.
class const GetOriginGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Health probe settings to the origin that is used to determine the health of the origin.
  final HealthProbeParametersResponse? healthProbeSettings,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The source of the content being delivered via CDN within given origin group.
  final List<ResourceReferenceResponse>? origins,

  /// Provisioning status of the origin group.
  final String? provisioningState,

  /// Resource status of the origin group.
  final String? resourceState,

  /// The JSON object that contains the properties to determine origin health using real requests/responses. This property is currently not supported.
  final ResponseBasedOriginErrorDetectionParametersResponse?
  responseBasedOriginErrorDetectionSettings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time in minutes to shift the traffic to the endpoint gradually when an unhealthy endpoint comes healthy or a new endpoint is added. Default is 10 mins. This property is currently not supported.
  final int? trafficRestorationTimeToHealedOrNewEndpointsInMinutes,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'healthProbeSettings': ?healthProbeSettings?.toMap(),
      'id': ?id,
      'name': ?name,
      'origins': ?switch (origins) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'responseBasedOriginErrorDetectionSettings':
          ?responseBasedOriginErrorDetectionSettings?.toMap(),
      'systemData': ?systemData?.toMap(),
      'trafficRestorationTimeToHealedOrNewEndpointsInMinutes':
          ?trafficRestorationTimeToHealedOrNewEndpointsInMinutes,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      healthProbeSettings: pulumi.decodeNullableObject(
        map['healthProbeSettings'],
        HealthProbeParametersResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      origins: pulumi.decodeOptional(
        map['origins'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      responseBasedOriginErrorDetectionSettings: pulumi.decodeNullableObject(
        map['responseBasedOriginErrorDetectionSettings'],
        ResponseBasedOriginErrorDetectionParametersResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      trafficRestorationTimeToHealedOrNewEndpointsInMinutes: pulumi
          .decodeOptional(
            map['trafficRestorationTimeToHealedOrNewEndpointsInMinutes'],
            pulumi.decodeInt,
          ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
