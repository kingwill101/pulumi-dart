// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_aprotected_managed_disk_details_response.dart';
import 'a2_ashared_disk_irerror_details_response.dart';
import 'a2_aunprotected_disk_details_response.dart';

/// A2A provider specific settings.
class const A2ASharedDiskReplicationDetailsResponse({
  /// The recovery point id to which the Virtual node was failed over.
  final pulumi.Input<String?>? failoverRecoveryPointId,

  /// Gets the Instance type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// The time (in UTC) when the last RPO value was calculated by Protection Service.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// The management Id.
  final pulumi.Input<String?>? managementId,

  /// The type of the monitoring job. The progress is contained in MonitoringPercentageCompletion property.
  final pulumi.Input<String?>? monitoringJobType,

  /// The percentage of the monitoring job. The type of the monitoring job is defined by MonitoringJobType property.
  final pulumi.Input<int?>? monitoringPercentageCompletion,

  /// Primary fabric location.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// The list of protected managed disks.
  final pulumi.Input<List<A2AProtectedManagedDiskDetailsResponse>?>?
  protectedManagedDisks,

  /// The recovery fabric location.
  final pulumi.Input<String?>? recoveryFabricLocation,

  /// The last RPO value in seconds.
  final pulumi.Input<double?>? rpoInSeconds,

  /// The IR Errors.
  final pulumi.Input<List<A2ASharedDiskIRErrorDetailsResponse>?>?
  sharedDiskIRErrors,

  /// The list of unprotected disks.
  final pulumi.Input<List<A2AUnprotectedDiskDetailsResponse>?>?
  unprotectedDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverRecoveryPointId': ?failoverRecoveryPointId,
      'instanceType': instanceType,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'managementId': ?managementId,
      'monitoringJobType': ?monitoringJobType,
      'monitoringPercentageCompletion': ?monitoringPercentageCompletion,
      'primaryFabricLocation': ?primaryFabricLocation,
      'protectedManagedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AProtectedManagedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            protectedManagedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AProtectedManagedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryFabricLocation': ?recoveryFabricLocation,
      'rpoInSeconds': ?rpoInSeconds,
      'sharedDiskIRErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2ASharedDiskIRErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            sharedDiskIRErrors,
            (value) =>
                pulumi.Input.encodeList<
                  A2ASharedDiskIRErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unprotectedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AUnprotectedDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            unprotectedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  A2AUnprotectedDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverRecoveryPointId: pulumi.decodeOptionalInput(
        map['failoverRecoveryPointId'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lastRpoCalculatedTime: pulumi.decodeOptionalInput(
        map['lastRpoCalculatedTime'],
        pulumi.decodeString,
      ),
      managementId: pulumi.decodeOptionalInput(
        map['managementId'],
        pulumi.decodeString,
      ),
      monitoringJobType: pulumi.decodeOptionalInput(
        map['monitoringJobType'],
        pulumi.decodeString,
      ),
      monitoringPercentageCompletion: pulumi.decodeOptionalInput(
        map['monitoringPercentageCompletion'],
        pulumi.decodeInt,
      ),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      protectedManagedDisks: pulumi.decodeOptionalInput(
        map['protectedManagedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AProtectedManagedDiskDetailsResponse.fromMap,
        ),
      ),
      recoveryFabricLocation: pulumi.decodeOptionalInput(
        map['recoveryFabricLocation'],
        pulumi.decodeString,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
      sharedDiskIRErrors: pulumi.decodeOptionalInput(
        map['sharedDiskIRErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          A2ASharedDiskIRErrorDetailsResponse.fromMap,
        ),
      ),
      unprotectedDisks: pulumi.decodeOptionalInput(
        map['unprotectedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AUnprotectedDiskDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
