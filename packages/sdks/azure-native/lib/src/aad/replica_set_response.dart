// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_alert_response.dart';
import 'health_monitor_response.dart';

/// Replica Set Definition
class const ReplicaSetResponse({
  /// List of Domain Controller IP Address
  required final pulumi.Input<List<String>> domainControllerIpAddress,

  /// External access ip address.
  required final pulumi.Input<String> externalAccessIpAddress,

  /// List of Domain Health Alerts
  required final pulumi.Input<List<HealthAlertResponse>> healthAlerts,

  /// Last domain evaluation run DateTime
  required final pulumi.Input<String> healthLastEvaluated,

  /// List of Domain Health Monitors
  required final pulumi.Input<List<HealthMonitorResponse>> healthMonitors,

  /// Virtual network location
  final pulumi.Input<String?>? location,

  /// ReplicaSet Id
  required final pulumi.Input<String> replicaSetId,

  /// Status of Domain Service instance
  required final pulumi.Input<String> serviceStatus,

  /// The name of the virtual network that Domain Services will be deployed on. The id of the subnet that Domain Services will be deployed on. /virtualNetwork/vnetName/subnets/subnetName.
  final pulumi.Input<String?>? subnetId,

  /// Virtual network site id
  required final pulumi.Input<String> vnetSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControllerIpAddress': domainControllerIpAddress,
      'externalAccessIpAddress': externalAccessIpAddress,
      'healthAlerts':
          pulumi.Input.mapInputValue<
            List<HealthAlertResponse>,
            List<Map<String, dynamic>>
          >(
            healthAlerts,
            (value) =>
                pulumi.Input.encodeList<
                  HealthAlertResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthLastEvaluated': healthLastEvaluated,
      'healthMonitors':
          pulumi.Input.mapInputValue<
            List<HealthMonitorResponse>,
            List<Map<String, dynamic>>
          >(
            healthMonitors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthMonitorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'replicaSetId': replicaSetId,
      'serviceStatus': serviceStatus,
      'subnetId': ?subnetId,
      'vnetSiteId': vnetSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControllerIpAddress: pulumi.decodeInput(
        map['domainControllerIpAddress'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalAccessIpAddress: pulumi.decodeInput(
        map['externalAccessIpAddress'],
        pulumi.decodeString,
      ),
      healthAlerts: pulumi.decodeInput(
        map['healthAlerts'],
        (value) => pulumi.decodeObjectList(value, HealthAlertResponse.fromMap),
      ),
      healthLastEvaluated: pulumi.decodeInput(
        map['healthLastEvaluated'],
        pulumi.decodeString,
      ),
      healthMonitors: pulumi.decodeInput(
        map['healthMonitors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthMonitorResponse.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      replicaSetId: pulumi.decodeInput(
        map['replicaSetId'],
        pulumi.decodeString,
      ),
      serviceStatus: pulumi.decodeInput(
        map['serviceStatus'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vnetSiteId: pulumi.decodeInput(map['vnetSiteId'], pulumi.decodeString),
    );
  }
}
