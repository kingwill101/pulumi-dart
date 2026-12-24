// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_shutdown_profile_response.dart';
import 'connection_profile_response.dart';
import 'identity_response.dart';
import 'lab_plan_network_profile_response.dart';
import 'resource_operation_error_response.dart';
import 'support_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLabPlan.
class const GetLabPlanResult({
  /// The allowed regions for the lab creator to use when creating labs using this lab plan.
  final List<String>? allowedRegions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The default lab shutdown profile. This can be changed on a lab resource and only provides a default profile.
  final AutoShutdownProfileResponse? defaultAutoShutdownProfile,

  /// The default lab connection profile. This can be changed on a lab resource and only provides a default profile.
  final ConnectionProfileResponse? defaultConnectionProfile,

  /// The lab plan network profile. To enforce lab network policies they must be defined here and cannot be changed when there are existing labs associated with this lab plan.
  final LabPlanNetworkProfileResponse? defaultNetworkProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Managed Identity Information
  final IdentityResponse? identity,

  /// Base Url of the lms instance this lab plan can link lab rosters against.
  final String? linkedLmsInstance,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Current provisioning state of the lab plan.
  final String? provisioningState,

  /// Error details of last operation done on lab plan.
  final ResourceOperationErrorResponse? resourceOperationError,

  /// Resource ID of the Shared Image Gallery attached to this lab plan. When saving a lab template virtual machine image it will be persisted in this gallery. Shared images from the gallery can be made available to use when creating new labs.
  final String? sharedGalleryId,

  /// Support contact information and instructions for users of the lab plan. This information is displayed to lab owners and virtual machine users for all labs in the lab plan.
  final SupportInfoResponse? supportInfo,

  /// Metadata pertaining to creation and last modification of the lab plan.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedRegions': ?allowedRegions,
      'azureApiVersion': ?azureApiVersion,
      'defaultAutoShutdownProfile': ?defaultAutoShutdownProfile?.toMap(),
      'defaultConnectionProfile': ?defaultConnectionProfile?.toMap(),
      'defaultNetworkProfile': ?defaultNetworkProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'linkedLmsInstance': ?linkedLmsInstance,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceOperationError': ?resourceOperationError?.toMap(),
      'sharedGalleryId': ?sharedGalleryId,
      'supportInfo': ?supportInfo?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedRegions: pulumi.decodeOptional(
        map['allowedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultAutoShutdownProfile: pulumi.decodeNullableObject(
        map['defaultAutoShutdownProfile'],
        AutoShutdownProfileResponse.fromMap,
      ),
      defaultConnectionProfile: pulumi.decodeNullableObject(
        map['defaultConnectionProfile'],
        ConnectionProfileResponse.fromMap,
      ),
      defaultNetworkProfile: pulumi.decodeNullableObject(
        map['defaultNetworkProfile'],
        LabPlanNetworkProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      linkedLmsInstance: pulumi.decodeOptional(
        map['linkedLmsInstance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceOperationError: pulumi.decodeNullableObject(
        map['resourceOperationError'],
        ResourceOperationErrorResponse.fromMap,
      ),
      sharedGalleryId: pulumi.decodeOptional(
        map['sharedGalleryId'],
        pulumi.decodeString,
      ),
      supportInfo: pulumi.decodeNullableObject(
        map['supportInfo'],
        SupportInfoResponse.fromMap,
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
    );
  }
}
