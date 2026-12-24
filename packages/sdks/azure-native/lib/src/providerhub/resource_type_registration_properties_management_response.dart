// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_access_role_response.dart';
import 'resource_provider_management_error_response_message_options_response.dart';
import 'resource_provider_management_expedited_rollout_metadata_response.dart';
import 'service_tree_info_response.dart';

/// The resource provider management.
class const ResourceTypeRegistrationPropertiesManagementResponse({
  /// The authorization owners.
  final pulumi.Input<List<String>?>? authorizationOwners,

  /// List of manifest owners for canary.
  final pulumi.Input<List<String>?>? canaryManifestOwners,

  /// Options for error response messages.
  final pulumi.Input<
    ResourceProviderManagementErrorResponseMessageOptionsResponse?
  >?
  errorResponseMessageOptions,

  /// Metadata for expedited rollout.
  final pulumi.Input<
    ResourceProviderManagementExpeditedRolloutMetadataResponse?
  >?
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
  final pulumi.Input<String?>? resourceAccessPolicy,

  /// The resource access roles.
  final pulumi.Input<List<ResourceAccessRoleResponse>?>? resourceAccessRoles,

  /// The schema owners.
  final pulumi.Input<List<String>?>? schemaOwners,

  /// The service tree infos.
  final pulumi.Input<List<ServiceTreeInfoResponse>?>? serviceTreeInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationOwners': ?authorizationOwners,
      'canaryManifestOwners': ?canaryManifestOwners,
      'errorResponseMessageOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManagementErrorResponseMessageOptionsResponse,
            Map<String, dynamic>
          >(errorResponseMessageOptions, (value) => value.toMap()),
      'expeditedRolloutMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderManagementExpeditedRolloutMetadataResponse,
            Map<String, dynamic>
          >(expeditedRolloutMetadata, (value) => value.toMap()),
      'expeditedRolloutSubmitters': ?expeditedRolloutSubmitters,
      'incidentContactEmail': ?incidentContactEmail,
      'incidentRoutingService': ?incidentRoutingService,
      'incidentRoutingTeam': ?incidentRoutingTeam,
      'manifestOwners': ?manifestOwners,
      'pcCode': ?pcCode,
      'profitCenterProgramId': ?profitCenterProgramId,
      'resourceAccessPolicy': ?resourceAccessPolicy,
      'resourceAccessRoles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceAccessRoleResponse>,
            List<Map<String, dynamic>>
          >(
            resourceAccessRoles,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceAccessRoleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaOwners': ?schemaOwners,
      'serviceTreeInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTreeInfoResponse>,
            List<Map<String, dynamic>>
          >(
            serviceTreeInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTreeInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        ResourceProviderManagementErrorResponseMessageOptionsResponse.fromMap,
      ),
      expeditedRolloutMetadata: pulumi.decodeOptionalObjectInput(
        map['expeditedRolloutMetadata'],
        ResourceProviderManagementExpeditedRolloutMetadataResponse.fromMap,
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
      resourceAccessPolicy: pulumi.decodeOptionalInput(
        map['resourceAccessPolicy'],
        pulumi.decodeString,
      ),
      resourceAccessRoles: pulumi.decodeOptionalInput(
        map['resourceAccessRoles'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceAccessRoleResponse.fromMap),
      ),
      schemaOwners: pulumi.decodeOptionalInput(
        map['schemaOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceTreeInfos: pulumi.decodeOptionalInput(
        map['serviceTreeInfos'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceTreeInfoResponse.fromMap),
      ),
    );
  }
}
