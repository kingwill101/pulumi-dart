// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_format_parameters_response.dart';
import 'managed_service_identity_response.dart';
import 'retention_policy_parameters_response.dart';
import 'traffic_analytics_properties_response.dart';

/// A flow log resource.
class const FlowLogResponse({
  /// Flag to enable/disable flow logging.
  final pulumi.Input<bool?>? enabled,

  /// Optional field to filter network traffic logs based on SrcIP, SrcPort, DstIP, DstPort, Protocol, Encryption, Direction and Action. If not specified, all network traffic will be logged.
  final pulumi.Input<String?>? enabledFilteringCriteria,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Parameters that define the configuration of traffic analytics.
  final pulumi.Input<TrafficAnalyticsPropertiesResponse?>?
  flowAnalyticsConfiguration,

  /// Parameters that define the flow log format.
  final pulumi.Input<FlowLogFormatParametersResponse?>? format,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// FlowLog resource Managed Identity
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the flow log.
  required final pulumi.Input<String> provisioningState,

  /// Parameters that define the retention policy for flow log.
  final pulumi.Input<RetentionPolicyParametersResponse?>? retentionPolicy,

  /// ID of the storage account which is used to store the flow log.
  required final pulumi.Input<String> storageId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Guid of network security group to which flow log will be applied.
  required final pulumi.Input<String> targetResourceGuid,

  /// ID of network security group to which flow log will be applied.
  required final pulumi.Input<String> targetResourceId,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'enabledFilteringCriteria': ?enabledFilteringCriteria,
      'etag': etag,
      'flowAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficAnalyticsPropertiesResponse,
            Map<String, dynamic>
          >(flowAnalyticsConfiguration, (value) => value.toMap()),
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            FlowLogFormatParametersResponse,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': name,
      'provisioningState': provisioningState,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicyParametersResponse,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'storageId': storageId,
      'tags': ?tags,
      'targetResourceGuid': targetResourceGuid,
      'targetResourceId': targetResourceId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      enabledFilteringCriteria: pulumi.decodeOptionalInput(
        map['enabledFilteringCriteria'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      flowAnalyticsConfiguration: pulumi.decodeOptionalObjectInput(
        map['flowAnalyticsConfiguration'],
        TrafficAnalyticsPropertiesResponse.fromMap,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        FlowLogFormatParametersResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        RetentionPolicyParametersResponse.fromMap,
      ),
      storageId: pulumi.decodeInput(map['storageId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGuid: pulumi.decodeInput(
        map['targetResourceGuid'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
