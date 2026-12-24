// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_instance_blue_green_deployment_target_instance_ip_address.dart';

class const DatabaseInstanceBlueGreenDeployment({
  /// Controls which environment is currently serving primary traffic. Valid values are `SOURCE` and `TARGET`. Defaults to `SOURCE`. Must be `SOURCE` when first creating a Blue-Green Deployment; changing this field from `SOURCE` to `TARGET` triggers the Blue-Green Deployment switchover.
  final pulumi.Input<String?>? activeEnvironment,

  /// Whether to also delete the old source (blue) instance when deleting the Blue-Green Deployment after a switchover (`activeEnvironment = "TARGET"`). Defaults to `false`.
  final pulumi.Input<bool?>? deleteOldSourceOnDestroy,

  /// The user-defined name for the Blue-Green Deployment. Must be 1-63 characters, start with a lowercase letter, and contain only lowercase letters, numbers, and hyphens. Cannot be changed while the deployment is active.
  required final pulumi.Input<String> deploymentName,

  /// User-provided description for the Blue-Green Deployment. Cannot be changed while the deployment is active.
  final pulumi.Input<String?>? description,

  /// The connection name of the old source (blue) instance, populated after switchover (`activeEnvironment = "TARGET"`).
  final pulumi.Input<String?>? oldSourceInstanceConnectionName,

  /// The name of the old source (blue) instance, populated after switchover (`activeEnvironment = "TARGET"`).
  final pulumi.Input<String?>? oldSourceInstanceName,

  /// The target database version for the green environment (for example, `MYSQL_8_0` or `POSTGRES_16`). If omitted, the green environment inherits the source instance's `databaseVersion`. Cannot be changed while the deployment is active.
  final pulumi.Input<String?>? targetDatabaseVersion,

  /// The connection name of the green (target) instance.
  final pulumi.Input<String?>? targetInstanceConnectionName,

  /// The IP addresses assigned to the green (target) instance. Structure is documented below.
  final pulumi.Input<
    List<DatabaseInstanceBlueGreenDeploymentTargetInstanceIpAddress>?
  >?
  targetInstanceIpAddresses,

  /// The name of the green (target) instance created for the Blue-Green Deployment.
  final pulumi.Input<String?>? targetInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeEnvironment': ?activeEnvironment,
      'deleteOldSourceOnDestroy': ?deleteOldSourceOnDestroy,
      'deploymentName': deploymentName,
      'description': ?description,
      'oldSourceInstanceConnectionName': ?oldSourceInstanceConnectionName,
      'oldSourceInstanceName': ?oldSourceInstanceName,
      'targetDatabaseVersion': ?targetDatabaseVersion,
      'targetInstanceConnectionName': ?targetInstanceConnectionName,
      'targetInstanceIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceBlueGreenDeploymentTargetInstanceIpAddress>,
            List<Map<String, dynamic>>
          >(
            targetInstanceIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceBlueGreenDeploymentTargetInstanceIpAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetInstanceName': ?targetInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeEnvironment: pulumi.decodeOptionalInput(
        map['activeEnvironment'],
        pulumi.decodeString,
      ),
      deleteOldSourceOnDestroy: pulumi.decodeOptionalInput(
        map['deleteOldSourceOnDestroy'],
        pulumi.decodeBool,
      ),
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      oldSourceInstanceConnectionName: pulumi.decodeOptionalInput(
        map['oldSourceInstanceConnectionName'],
        pulumi.decodeString,
      ),
      oldSourceInstanceName: pulumi.decodeOptionalInput(
        map['oldSourceInstanceName'],
        pulumi.decodeString,
      ),
      targetDatabaseVersion: pulumi.decodeOptionalInput(
        map['targetDatabaseVersion'],
        pulumi.decodeString,
      ),
      targetInstanceConnectionName: pulumi.decodeOptionalInput(
        map['targetInstanceConnectionName'],
        pulumi.decodeString,
      ),
      targetInstanceIpAddresses: pulumi.decodeOptionalInput(
        map['targetInstanceIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceBlueGreenDeploymentTargetInstanceIpAddress.fromMap,
        ),
      ),
      targetInstanceName: pulumi.decodeOptionalInput(
        map['targetInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
