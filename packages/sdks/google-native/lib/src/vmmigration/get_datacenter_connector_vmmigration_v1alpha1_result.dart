// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'available_updates_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'upgrade_status_response_vmmigration_v1alpha1.dart';

/// Result data returned by getDatacenterConnector.
class const GetDatacenterConnectorVmmigrationV1alpha1Result({
  /// Appliance OVA version. This is the OVA which is manually installed by the user and contains the infrastructure for the automatically updatable components on the appliance.
  final String? applianceInfrastructureVersion,

  /// Appliance last installed update bundle version. This is the version of the automatically updatable components on the appliance.
  final String? applianceSoftwareVersion,

  /// The available versions for updating this appliance.
  final AvailableUpdatesResponseVmmigrationV1alpha1? availableVersions,

  /// The communication channel between the datacenter connector and Google Cloud.
  final String? bucket,

  /// The time the connector was created (as an API call, not when it was actually installed).
  final String? createTime,

  /// Provides details on the state of the Datacenter Connector in case of an error.
  final StatusResponseVmmigrationV1alpha1? error,

  /// The connector's name.
  final String? name,

  /// Immutable. A unique key for this connector. This key is internal to the OVA connector and is supplied with its creation during the registration process and can not be modified.
  final String? registrationId,

  /// The service account to use in the connector when communicating with the cloud.
  final String? serviceAccount,

  /// State of the DatacenterConnector, as determined by the health checks.
  final String? state,

  /// The time the state was last set.
  final String? stateTime,

  /// The last time the connector was updated with an API call.
  final String? updateTime,

  /// The status of the current / last upgradeAppliance operation.
  final UpgradeStatusResponseVmmigrationV1alpha1? upgradeStatus,

  /// The version running in the DatacenterConnector. This is supplied by the OVA connector during the registration process and can not be modified.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceInfrastructureVersion': ?applianceInfrastructureVersion,
      'applianceSoftwareVersion': ?applianceSoftwareVersion,
      'availableVersions': ?availableVersions?.toMap(),
      'bucket': ?bucket,
      'createTime': ?createTime,
      'error': ?error?.toMap(),
      'name': ?name,
      'registrationId': ?registrationId,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
      'stateTime': ?stateTime,
      'updateTime': ?updateTime,
      'upgradeStatus': ?upgradeStatus?.toMap(),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceInfrastructureVersion: pulumi.decodeOptional(
        map['applianceInfrastructureVersion'],
        pulumi.decodeString,
      ),
      applianceSoftwareVersion: pulumi.decodeOptional(
        map['applianceSoftwareVersion'],
        pulumi.decodeString,
      ),
      availableVersions: pulumi.decodeNullableObject(
        map['availableVersions'],
        AvailableUpdatesResponseVmmigrationV1alpha1.fromMap,
      ),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      registrationId: pulumi.decodeOptional(
        map['registrationId'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgradeStatus: pulumi.decodeNullableObject(
        map['upgradeStatus'],
        UpgradeStatusResponseVmmigrationV1alpha1.fromMap,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
