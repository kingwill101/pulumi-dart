// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// Drill monitoring properties.
class const MonitoringPropertiesOfDrillResponse({
  /// Full ARM Id of the Data collection endpoint created by Resiliency service which will route data for service group and its resources.
  required final pulumi.Input<String> dataCollectionEndpointId,

  /// Identity to use for Drill monitoring operations.
  final pulumi.Input<AssociatedIdentityResponse?>? identity,

  /// Full ARM Id of the Log analytics workspace created by Resiliency service where health data is collected.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// Full ARM Id of the Data collection rule created by Resiliency service which will route data for RAW health data for service group resources.
  required final pulumi.Input<String> rawMetricsDataCollectionRuleId,

  /// Full ARM Id of the Data collection rule created by Resiliency service which will route data for Aggregate health data of service group.
  required final pulumi.Input<String> serviceGroupMetricsDataCollectionRuleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointId': dataCollectionEndpointId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'rawMetricsDataCollectionRuleId': rawMetricsDataCollectionRuleId,
      'serviceGroupMetricsDataCollectionRuleId':
          serviceGroupMetricsDataCollectionRuleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointId: pulumi.decodeInput(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      rawMetricsDataCollectionRuleId: pulumi.decodeInput(
        map['rawMetricsDataCollectionRuleId'],
        pulumi.decodeString,
      ),
      serviceGroupMetricsDataCollectionRuleId: pulumi.decodeInput(
        map['serviceGroupMetricsDataCollectionRuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
