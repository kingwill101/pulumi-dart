// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_upgrade_policy_response.dart';
import 'application_user_assigned_identity_response.dart';
import 'managed_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagedClusterApplication.
class const GetManagedClusterApplicationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource identifier.
  final String? id,

  /// Describes the managed identities for an Azure resource.
  final ManagedIdentityResponse? identity,

  /// Resource location depends on the parent resource.
  final String? location,

  /// List of user assigned identities for the application, each mapped to a friendly name.
  final List<ApplicationUserAssignedIdentityResponse>? managedIdentities,

  /// Azure resource name.
  final String? name,

  /// List of application parameters with overridden values from their default values specified in the application manifest.
  final Map<String, String>? parameters,

  /// The current deployment or provisioning state, which only appears in the response
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Azure resource tags.
  final Map<String, String>? tags,

  /// Azure resource type.
  final String? type,

  /// Describes the policy for a monitored application upgrade.
  final ApplicationUpgradePolicyResponse? upgradePolicy,

  /// The version of the application type as defined in the application manifest.
  /// This name must be the full Arm Resource ID for the referenced application type version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedIdentities': ?switch (managedIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationUserAssignedIdentityResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'parameters': ?parameters,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'upgradePolicy': ?upgradePolicy?.toMap(),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedIdentities: pulumi.decodeOptional(
        map['managedIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationUserAssignedIdentityResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upgradePolicy: pulumi.decodeNullableObject(
        map['upgradePolicy'],
        ApplicationUpgradePolicyResponse.fromMap,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
