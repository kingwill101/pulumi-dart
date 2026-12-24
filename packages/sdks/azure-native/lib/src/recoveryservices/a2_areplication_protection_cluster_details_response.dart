// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';

/// A2A provider specific settings.
class const A2AReplicationProtectionClusterDetailsResponse({
  /// The cluster management Id.
  final pulumi.Input<String?>? clusterManagementId,

  /// The recovery point Id to which the cluster was failed over.
  final pulumi.Input<String?>? failoverRecoveryPointId,

  /// The initial primary extended location.
  final pulumi.Input<ExtendedLocationResponse?>? initialPrimaryExtendedLocation,

  /// The initial primary fabric location.
  final pulumi.Input<String?>? initialPrimaryFabricLocation,

  /// The initial primary availability zone.
  final pulumi.Input<String?>? initialPrimaryZone,

  /// The initial recovery extended location.
  final pulumi.Input<ExtendedLocationResponse?>?
  initialRecoveryExtendedLocation,

  /// The initial recovery fabric location.
  final pulumi.Input<String?>? initialRecoveryFabricLocation,

  /// The initial recovery availability zone.
  final pulumi.Input<String?>? initialRecoveryZone,

  /// Gets the Instance type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// The time (in UTC) when the last RPO value was calculated by Protection Service.
  final pulumi.Input<String?>? lastRpoCalculatedTime,

  /// An id that survives actions like switch protection which change the backing PE/CPE objects internally.The lifecycle id gets carried forward to have a link/continuity in being able to have an Id that denotes the "same" protected cluster even though other internal Ids/ARM Id might be changing.
  final pulumi.Input<String?>? lifecycleId,

  /// Whether Multi VM group is auto created or specified by user.
  final pulumi.Input<String?>? multiVmGroupCreateOption,

  /// The multi vm group Id.
  final pulumi.Input<String?>? multiVmGroupId,

  /// The multi vm group name.
  final pulumi.Input<String?>? multiVmGroupName,

  /// The primary availability zone.
  final pulumi.Input<String?>? primaryAvailabilityZone,

  /// The primary Extended Location.
  final pulumi.Input<ExtendedLocationResponse?>? primaryExtendedLocation,

  /// Primary fabric location.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// The recovery availability zone.
  final pulumi.Input<String?>? recoveryAvailabilityZone,

  /// The recovery Extended Location.
  final pulumi.Input<ExtendedLocationResponse?>? recoveryExtendedLocation,

  /// The recovery fabric location.
  final pulumi.Input<String?>? recoveryFabricLocation,

  /// The last RPO value in seconds.
  final pulumi.Input<double?>? rpoInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterManagementId': ?clusterManagementId,
      'failoverRecoveryPointId': ?failoverRecoveryPointId,
      'initialPrimaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialPrimaryExtendedLocation, (value) => value.toMap()),
      'initialPrimaryFabricLocation': ?initialPrimaryFabricLocation,
      'initialPrimaryZone': ?initialPrimaryZone,
      'initialRecoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(initialRecoveryExtendedLocation, (value) => value.toMap()),
      'initialRecoveryFabricLocation': ?initialRecoveryFabricLocation,
      'initialRecoveryZone': ?initialRecoveryZone,
      'instanceType': instanceType,
      'lastRpoCalculatedTime': ?lastRpoCalculatedTime,
      'lifecycleId': ?lifecycleId,
      'multiVmGroupCreateOption': ?multiVmGroupCreateOption,
      'multiVmGroupId': ?multiVmGroupId,
      'multiVmGroupName': ?multiVmGroupName,
      'primaryAvailabilityZone': ?primaryAvailabilityZone,
      'primaryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(primaryExtendedLocation, (value) => value.toMap()),
      'primaryFabricLocation': ?primaryFabricLocation,
      'recoveryAvailabilityZone': ?recoveryAvailabilityZone,
      'recoveryExtendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(recoveryExtendedLocation, (value) => value.toMap()),
      'recoveryFabricLocation': ?recoveryFabricLocation,
      'rpoInSeconds': ?rpoInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterManagementId: pulumi.decodeOptionalInput(
        map['clusterManagementId'],
        pulumi.decodeString,
      ),
      failoverRecoveryPointId: pulumi.decodeOptionalInput(
        map['failoverRecoveryPointId'],
        pulumi.decodeString,
      ),
      initialPrimaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialPrimaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialPrimaryFabricLocation: pulumi.decodeOptionalInput(
        map['initialPrimaryFabricLocation'],
        pulumi.decodeString,
      ),
      initialPrimaryZone: pulumi.decodeOptionalInput(
        map['initialPrimaryZone'],
        pulumi.decodeString,
      ),
      initialRecoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['initialRecoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      initialRecoveryFabricLocation: pulumi.decodeOptionalInput(
        map['initialRecoveryFabricLocation'],
        pulumi.decodeString,
      ),
      initialRecoveryZone: pulumi.decodeOptionalInput(
        map['initialRecoveryZone'],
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
      lifecycleId: pulumi.decodeOptionalInput(
        map['lifecycleId'],
        pulumi.decodeString,
      ),
      multiVmGroupCreateOption: pulumi.decodeOptionalInput(
        map['multiVmGroupCreateOption'],
        pulumi.decodeString,
      ),
      multiVmGroupId: pulumi.decodeOptionalInput(
        map['multiVmGroupId'],
        pulumi.decodeString,
      ),
      multiVmGroupName: pulumi.decodeOptionalInput(
        map['multiVmGroupName'],
        pulumi.decodeString,
      ),
      primaryAvailabilityZone: pulumi.decodeOptionalInput(
        map['primaryAvailabilityZone'],
        pulumi.decodeString,
      ),
      primaryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['primaryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      recoveryAvailabilityZone: pulumi.decodeOptionalInput(
        map['recoveryAvailabilityZone'],
        pulumi.decodeString,
      ),
      recoveryExtendedLocation: pulumi.decodeOptionalObjectInput(
        map['recoveryExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      recoveryFabricLocation: pulumi.decodeOptionalInput(
        map['recoveryFabricLocation'],
        pulumi.decodeString,
      ),
      rpoInSeconds: pulumi.decodeOptionalInput(
        map['rpoInSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}
