// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_upgrade_policy.dart';
import 'application_user_assigned_identity.dart';
import 'managed_identity.dart';

/// {@template pulumi_servicefabric_managed_cluster_application_args_doc}
/// The set of arguments for ManagedClusterApplication.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_application_args_doc}
class const ManagedClusterApplicationArgs({
  /// The name of the application resource.
  final pulumi.Input<String?>? applicationName,

  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// Describes the managed identities for an Azure resource.
  final pulumi.Input<ManagedIdentity?>? identity,

  /// Resource location depends on the parent resource.
  final pulumi.Input<String?>? location,

  /// List of user assigned identities for the application, each mapped to a friendly name.
  final pulumi.Input<List<ApplicationUserAssignedIdentity>?>? managedIdentities,

  /// List of application parameters with overridden values from their default values specified in the application manifest.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Describes the policy for a monitored application upgrade.
  final pulumi.Input<ApplicationUpgradePolicy?>? upgradePolicy,

  /// The version of the application type as defined in the application manifest.
  /// This name must be the full Arm Resource ID for the referenced application type version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'clusterName': clusterName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationUserAssignedIdentity>,
            List<Map<String, dynamic>>
          >(
            managedIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationUserAssignedIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedIdentities: pulumi.decodeOptionalInput(
        map['managedIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationUserAssignedIdentity.fromMap,
        ),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        ApplicationUpgradePolicy.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
