// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_format_parameters_response.dart';
import 'managed_service_identity_response.dart';
import 'retention_policy_parameters_response.dart';
import 'traffic_analytics_properties_response.dart';

/// Result data returned by getFlowLog.
class const GetFlowLogResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Flag to enable/disable flow logging.
  final bool? enabled,

  /// Optional field to filter network traffic logs based on SrcIP, SrcPort, DstIP, DstPort, Protocol, Encryption, Direction and Action. If not specified, all network traffic will be logged.
  final String? enabledFilteringCriteria,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Parameters that define the configuration of traffic analytics.
  final TrafficAnalyticsPropertiesResponse? flowAnalyticsConfiguration,

  /// Parameters that define the flow log format.
  final FlowLogFormatParametersResponse? format,

  /// Resource ID.
  final String? id,

  /// FlowLog resource Managed Identity
  final ManagedServiceIdentityResponse? identity,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the flow log.
  final String? provisioningState,

  /// Parameters that define the retention policy for flow log.
  final RetentionPolicyParametersResponse? retentionPolicy,

  /// ID of the storage account which is used to store the flow log.
  final String? storageId,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Guid of network security group to which flow log will be applied.
  final String? targetResourceGuid,

  /// ID of network security group to which flow log will be applied.
  final String? targetResourceId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'enabled': ?enabled,
      'enabledFilteringCriteria': ?enabledFilteringCriteria,
      'etag': ?etag,
      'flowAnalyticsConfiguration': ?flowAnalyticsConfiguration?.toMap(),
      'format': ?format?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'retentionPolicy': ?retentionPolicy?.toMap(),
      'storageId': ?storageId,
      'tags': ?tags,
      'targetResourceGuid': ?targetResourceGuid,
      'targetResourceId': ?targetResourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      enabledFilteringCriteria: pulumi.decodeOptional(
        map['enabledFilteringCriteria'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      flowAnalyticsConfiguration: pulumi.decodeNullableObject(
        map['flowAnalyticsConfiguration'],
        TrafficAnalyticsPropertiesResponse.fromMap,
      ),
      format: pulumi.decodeNullableObject(
        map['format'],
        FlowLogFormatParametersResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeNullableObject(
        map['retentionPolicy'],
        RetentionPolicyParametersResponse.fromMap,
      ),
      storageId: pulumi.decodeOptional(map['storageId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGuid: pulumi.decodeOptional(
        map['targetResourceGuid'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeOptional(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
