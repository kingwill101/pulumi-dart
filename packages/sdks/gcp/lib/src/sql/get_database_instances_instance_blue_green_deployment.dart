// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_blue_green_deployment_target_instance_ip_address.dart';

class const GetDatabaseInstancesInstanceBlueGreenDeployment({
  /// Permissible values: "SOURCE" (default) or "TARGET". Changing to "TARGET" triggers the atomic switchover.
  required final pulumi.Input<String> activeEnvironment,

  /// Defaults to false. If true, removing the blueGreenDeployment block after switchover automatically deletes the former Blue (Source) instance from GCP.
  required final pulumi.Input<bool> deleteOldSourceOnDestroy,

  /// A unique identifier for the blue-green deployment within the project and region.
  required final pulumi.Input<String> deploymentName,

  /// User-provided description for the blue-green deployment.
  required final pulumi.Input<String> description,

  /// Auth Proxy connection string for the former Blue instance post-switchover.
  required final pulumi.Input<String> oldSourceInstanceConnectionName,

  /// Renamed GCP identifier of the former Blue (Source) instance post-switchover.
  required final pulumi.Input<String> oldSourceInstanceName,

  /// The target database version for Major Version Upgrades (e.g., MYSQL_8_4 or POSTGRES_15).
  required final pulumi.Input<String> targetDatabaseVersion,

  /// The Cloud SQL Auth Proxy connection string for the Green instance.
  required final pulumi.Input<String> targetInstanceConnectionName,

  /// Standard Cloud SQL IP address list for the Green instance.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceBlueGreenDeploymentTargetInstanceIpAddress>
  >
  targetInstanceIpAddresses,

  /// The auto-generated name of the Green instance (e.g., my-prod-mysql-target-xxxx).
  required final pulumi.Input<String> targetInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeEnvironment': activeEnvironment,
      'deleteOldSourceOnDestroy': deleteOldSourceOnDestroy,
      'deploymentName': deploymentName,
      'description': description,
      'oldSourceInstanceConnectionName': oldSourceInstanceConnectionName,
      'oldSourceInstanceName': oldSourceInstanceName,
      'targetDatabaseVersion': targetDatabaseVersion,
      'targetInstanceConnectionName': targetInstanceConnectionName,
      'targetInstanceIpAddresses':
          pulumi.Input.mapInputValue<
            List<
              GetDatabaseInstancesInstanceBlueGreenDeploymentTargetInstanceIpAddress
            >,
            List<Map<String, dynamic>>
          >(
            targetInstanceIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceBlueGreenDeploymentTargetInstanceIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetInstanceName': targetInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeEnvironment: pulumi.decodeInput(
        map['activeEnvironment'],
        pulumi.decodeString,
      ),
      deleteOldSourceOnDestroy: pulumi.decodeInput(
        map['deleteOldSourceOnDestroy'],
        pulumi.decodeBool,
      ),
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      oldSourceInstanceConnectionName: pulumi.decodeInput(
        map['oldSourceInstanceConnectionName'],
        pulumi.decodeString,
      ),
      oldSourceInstanceName: pulumi.decodeInput(
        map['oldSourceInstanceName'],
        pulumi.decodeString,
      ),
      targetDatabaseVersion: pulumi.decodeInput(
        map['targetDatabaseVersion'],
        pulumi.decodeString,
      ),
      targetInstanceConnectionName: pulumi.decodeInput(
        map['targetInstanceConnectionName'],
        pulumi.decodeString,
      ),
      targetInstanceIpAddresses: pulumi.decodeInput(
        map['targetInstanceIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceBlueGreenDeploymentTargetInstanceIpAddress
              .fromMap,
        ),
      ),
      targetInstanceName: pulumi.decodeInput(
        map['targetInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
