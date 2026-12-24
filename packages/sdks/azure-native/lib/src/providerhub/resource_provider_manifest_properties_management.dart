// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_access_policy.dart';
import 'resource_access_role.dart';
import 'resource_provider_management_error_response_message_options.dart';
import 'resource_provider_management_expedited_rollout_metadata.dart';
import 'service_tree_info.dart';

/// The resource provider management.
class const ResourceProviderManifestPropertiesManagement({
  /// The authorization owners.
  final pulumi.Input<List<String>?>? authorizationOwners,

  /// List of manifest owners for canary.
  final pulumi.Input<List<String>?>? canaryManifestOwners,

  /// Options for error response messages.
  final pulumi.Input<ResourceProviderManagementErrorResponseMessageOptions?>?
  errorResponseMessageOptions,

  /// Metadata for expedited rollout.
  final pulumi.Input<ResourceProviderManagementExpeditedRolloutMetadata?>?
  expeditedRolloutMetadata,

  /// List of expedited rollout submitters.
  final pulumi.Input<List<String>?>? expeditedRolloutSubmitters,

  /// The incident contact email.
  final pulumi.Input<String?>? incidentContactEmail,

  /// The incident routing service.
  final pulumi.Input<String?>? incidentRoutingService,

  /// The incident routing team.
  final pulumi.Input<String?>? incidentRoutingTeam,

  /// The manifest owners.
  final pulumi.Input<List<String>?>? manifestOwners,

  /// The profit center code for the subscription.
  final pulumi.Input<String?>? pcCode,

  /// The profit center program id for the subscription.
  final pulumi.Input<String?>? profitCenterProgramId,

  /// The resource access policy.
  final pulumi.Input<ResourceAccessPolicy?>? resourceAccessPolicy,

  /// The resource access roles.
  final pulumi.Input<List<ResourceAccessRole>?>? resourceAccessRoles,

  /// The schema owners.
  final pulumi.Input<List<String>?>? schemaOwners,

  /// The service tree infos.
  final pulumi.Input<List<ServiceTreeInfo>?>? serviceTreeInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationOwners': ?authorizationOwners,
      'canaryManifestOwners': ?canaryManifestOwners,
      'errorResponseMessageOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManagementErrorResponseMessageOptions,
            Map<String, dynamic>
          >(errorResponseMessageOptions, (value) => value.toMap()),
      'expeditedRolloutMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManagementExpeditedRolloutMetadata,
            Map<String, dynamic>
          >(expeditedRolloutMetadata, (value) => value.toMap()),
      'expeditedRolloutSubmitters': ?expeditedRolloutSubmitters,
      'incidentContactEmail': ?incidentContactEmail,
      'incidentRoutingService': ?incidentRoutingService,
      'incidentRoutingTeam': ?incidentRoutingTeam,
      'manifestOwners': ?manifestOwners,
      'pcCode': ?pcCode,
      'profitCenterProgramId': ?profitCenterProgramId,
      'resourceAccessPolicy':
          ?pulumi.Input.mapOptionalInputValue<ResourceAccessPolicy, String>(
            resourceAccessPolicy,
            (value) => value.wireValue,
          ),
      'resourceAccessRoles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceAccessRole>,
            List<Map<String, dynamic>>
          >(
            resourceAccessRoles,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceAccessRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaOwners': ?schemaOwners,
      'serviceTreeInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTreeInfo>,
            List<Map<String, dynamic>>
          >(
            serviceTreeInfos,
            (value) =>
                pulumi.Input.encodeList<ServiceTreeInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationOwners: pulumi.decodeOptionalInput(
        map['authorizationOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      canaryManifestOwners: pulumi.decodeOptionalInput(
        map['canaryManifestOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      errorResponseMessageOptions: pulumi.decodeOptionalObjectInput(
        map['errorResponseMessageOptions'],
        ResourceProviderManagementErrorResponseMessageOptions.fromMap,
      ),
      expeditedRolloutMetadata: pulumi.decodeOptionalObjectInput(
        map['expeditedRolloutMetadata'],
        ResourceProviderManagementExpeditedRolloutMetadata.fromMap,
      ),
      expeditedRolloutSubmitters: pulumi.decodeOptionalInput(
        map['expeditedRolloutSubmitters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      incidentContactEmail: pulumi.decodeOptionalInput(
        map['incidentContactEmail'],
        pulumi.decodeString,
      ),
      incidentRoutingService: pulumi.decodeOptionalInput(
        map['incidentRoutingService'],
        pulumi.decodeString,
      ),
      incidentRoutingTeam: pulumi.decodeOptionalInput(
        map['incidentRoutingTeam'],
        pulumi.decodeString,
      ),
      manifestOwners: pulumi.decodeOptionalInput(
        map['manifestOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pcCode: pulumi.decodeOptionalInput(map['pcCode'], pulumi.decodeString),
      profitCenterProgramId: pulumi.decodeOptionalInput(
        map['profitCenterProgramId'],
        pulumi.decodeString,
      ),
      resourceAccessPolicy: pulumi.decodeEnumOptionalInput(
        map['resourceAccessPolicy'],
        ResourceAccessPolicy.fromValue,
      ),
      resourceAccessRoles: pulumi.decodeOptionalInput(
        map['resourceAccessRoles'],
        (value) => pulumi.decodeObjectList(value, ResourceAccessRole.fromMap),
      ),
      schemaOwners: pulumi.decodeOptionalInput(
        map['schemaOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceTreeInfos: pulumi.decodeOptionalInput(
        map['serviceTreeInfos'],
        (value) => pulumi.decodeObjectList(value, ServiceTreeInfo.fromMap),
      ),
    );
  }
}
