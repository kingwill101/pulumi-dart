// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_assuredworkloads_v1beta1_workload_cjissettings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_compliance_status_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_ekm_provisioning_response_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_fedramp_high_settings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_fedramp_moderate_settings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_il4_settings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_kmssettings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_partner_permissions_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_resource_info_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_resource_settings_response.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_saa_enrollment_response_response.dart';

/// Result data returned by getWorkload.
class const GetWorkloadAssuredworkloadsV1beta1Result({
  /// Optional. The billing account used for the resources which are direct children of workload. This billing account is initially associated with the resources created as part of Workload creation. After the initial creation of these resources, the customer can change the assigned billing account. The resource name has the form `billingAccounts/{billing_account_id}`. For example, `billingAccounts/012345-567890-ABCDEF`.
  final String? billingAccount,

  /// Input only. Immutable. Settings specific to resources needed for CJIS.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadCJISSettingsResponse?
  cjisSettings,

  /// Immutable. Compliance Regime associated with this workload.
  final String? complianceRegime,

  /// Count of active Violations in the Workload.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadComplianceStatusResponse?
  complianceStatus,

  /// Urls for services which are compliant for this Assured Workload, but which are currently disallowed by the ResourceUsageRestriction org policy. Invoke RestrictAllowedResources endpoint to allow your project developers to use these services in their environment.
  final List<String>? compliantButDisallowedServices,

  /// Immutable. The Workload creation timestamp.
  final String? createTime,

  /// The user-assigned display name of the Workload. When present it must be between 4 to 30 characters. Allowed characters are: lowercase and uppercase letters, numbers, hyphen, and spaces. Example: My Workload
  final String? displayName,

  /// Represents the Ekm Provisioning State of the given workload.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadEkmProvisioningResponseResponse?
  ekmProvisioningResponse,

  /// Optional. Indicates the sovereignty status of the given workload. Currently meant to be used by Europe/Canada customers.
  final bool? enableSovereignControls,

  /// Optional. ETag of the workload, it is calculated on the basis of the Workload contents. It will be used in Update & Delete operations.
  final String? etag,

  /// Input only. Immutable. Settings specific to resources needed for FedRAMP High.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampHighSettingsResponse?
  fedrampHighSettings,

  /// Input only. Immutable. Settings specific to resources needed for FedRAMP Moderate.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettingsResponse?
  fedrampModerateSettings,

  /// Input only. Immutable. Settings specific to resources needed for IL4.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadIL4SettingsResponse?
  il4Settings,

  /// Represents the KAJ enrollment state of the given workload.
  final String? kajEnrollmentState,

  /// Input only. Settings used to create a CMEK crypto key. When set, a project with a KMS CMEK key is provisioned. This field is deprecated as of Feb 28, 2022. In order to create a Keyring, callers should specify, ENCRYPTION_KEYS_PROJECT or KEYRING in ResourceSettings.resource_type field.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse?
  kmsSettings,

  /// Optional. Labels applied to the workload.
  final Map<String, String>? labels,

  /// Optional. The resource name of the workload. Format: organizations/{organization}/locations/{location}/workloads/{workload} Read-only.
  final String? name,

  /// Optional. Partner regime associated with this workload.
  final String? partner,

  /// Optional. Permissions granted to the AW Partner SA account for the customer workload
  final GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissionsResponse?
  partnerPermissions,

  /// Input only. The parent resource for the resources managed by this Assured Workload. May be either empty or a folder resource which is a child of the Workload parent. If not specified all resources are created under the parent organization. Format: folders/{folder_id}
  final String? provisionedResourcesParent,

  /// Indicates whether resource monitoring is enabled for workload or not. It is true when Resource feed is subscribed to AWM topic and AWM Service Agent Role is binded to AW Service Account for resource Assured workload.
  final bool? resourceMonitoringEnabled,

  /// Input only. Resource properties that are used to customize workload resources. These properties (such as custom project id) will be used to create workload resources if possible. This field is optional.
  final List<
    GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResponse
  >?
  resourceSettings,

  /// The resources associated with this workload. These resources will be created when creating the workload. If any of the projects already exist, the workload creation will fail. Always read only.
  final List<GoogleCloudAssuredworkloadsV1beta1WorkloadResourceInfoResponse>?
  resources,

  /// Represents the SAA enrollment response of the given workload. SAA enrollment response is queried during GetWorkload call. In failure cases, user friendly error message is shown in SAA details page.
  final GoogleCloudAssuredworkloadsV1beta1WorkloadSaaEnrollmentResponseResponse?
  saaEnrollmentResponse,

  /// Optional. Indicates whether the e-mail notification for a violation is enabled for a workload. This value will be by default True, and if not present will be considered as true. This should only be updated via updateWorkload call. Any Changes to this field during the createWorkload call will not be honored. This will always be true while creating the workload.
  final bool? violationNotificationsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccount': ?billingAccount,
      'cjisSettings': ?cjisSettings?.toMap(),
      'complianceRegime': ?complianceRegime,
      'complianceStatus': ?complianceStatus?.toMap(),
      'compliantButDisallowedServices': ?compliantButDisallowedServices,
      'createTime': ?createTime,
      'displayName': ?displayName,
      'ekmProvisioningResponse': ?ekmProvisioningResponse?.toMap(),
      'enableSovereignControls': ?enableSovereignControls,
      'etag': ?etag,
      'fedrampHighSettings': ?fedrampHighSettings?.toMap(),
      'fedrampModerateSettings': ?fedrampModerateSettings?.toMap(),
      'il4Settings': ?il4Settings?.toMap(),
      'kajEnrollmentState': ?kajEnrollmentState,
      'kmsSettings': ?kmsSettings?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'partner': ?partner,
      'partnerPermissions': ?partnerPermissions?.toMap(),
      'provisionedResourcesParent': ?provisionedResourcesParent,
      'resourceMonitoringEnabled': ?resourceMonitoringEnabled,
      'resourceSettings': ?switch (resourceSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAssuredworkloadsV1beta1WorkloadResourceInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'saaEnrollmentResponse': ?saaEnrollmentResponse?.toMap(),
      'violationNotificationsEnabled': ?violationNotificationsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccount: pulumi.decodeOptional(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      cjisSettings: pulumi.decodeNullableObject(
        map['cjisSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadCJISSettingsResponse.fromMap,
      ),
      complianceRegime: pulumi.decodeOptional(
        map['complianceRegime'],
        pulumi.decodeString,
      ),
      complianceStatus: pulumi.decodeNullableObject(
        map['complianceStatus'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadComplianceStatusResponse
            .fromMap,
      ),
      compliantButDisallowedServices: pulumi.decodeOptional(
        map['compliantButDisallowedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      ekmProvisioningResponse: pulumi.decodeNullableObject(
        map['ekmProvisioningResponse'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadEkmProvisioningResponseResponse
            .fromMap,
      ),
      enableSovereignControls: pulumi.decodeOptional(
        map['enableSovereignControls'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fedrampHighSettings: pulumi.decodeNullableObject(
        map['fedrampHighSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampHighSettingsResponse
            .fromMap,
      ),
      fedrampModerateSettings: pulumi.decodeNullableObject(
        map['fedrampModerateSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettingsResponse
            .fromMap,
      ),
      il4Settings: pulumi.decodeNullableObject(
        map['il4Settings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadIL4SettingsResponse.fromMap,
      ),
      kajEnrollmentState: pulumi.decodeOptional(
        map['kajEnrollmentState'],
        pulumi.decodeString,
      ),
      kmsSettings: pulumi.decodeNullableObject(
        map['kmsSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partner: pulumi.decodeOptional(map['partner'], pulumi.decodeString),
      partnerPermissions: pulumi.decodeNullableObject(
        map['partnerPermissions'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissionsResponse
            .fromMap,
      ),
      provisionedResourcesParent: pulumi.decodeOptional(
        map['provisionedResourcesParent'],
        pulumi.decodeString,
      ),
      resourceMonitoringEnabled: pulumi.decodeOptional(
        map['resourceMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      resourceSettings: pulumi.decodeOptional(
        map['resourceSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResponse
              .fromMap,
        ),
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAssuredworkloadsV1beta1WorkloadResourceInfoResponse
              .fromMap,
        ),
      ),
      saaEnrollmentResponse: pulumi.decodeNullableObject(
        map['saaEnrollmentResponse'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadSaaEnrollmentResponseResponse
            .fromMap,
      ),
      violationNotificationsEnabled: pulumi.decodeOptional(
        map['violationNotificationsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
