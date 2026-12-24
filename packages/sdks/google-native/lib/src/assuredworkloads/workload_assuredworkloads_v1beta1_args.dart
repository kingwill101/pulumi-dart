// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_assuredworkloads_v1beta1_workload_cjissettings.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_fedramp_high_settings.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_fedramp_moderate_settings.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_il4_settings.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_kmssettings.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_partner_permissions.dart';
import 'google_cloud_assuredworkloads_v1beta1_workload_resource_settings.dart';
import 'workload_compliance_regime_assuredworkloads_v1beta1.dart';
import 'workload_partner_assuredworkloads_v1beta1.dart';

/// {@template pulumi_assuredworkloads_v1beta1_workload_assuredworkloads_v1beta1_args_doc}
/// The set of arguments for Workload.
/// {@endtemplate}
/// {@macro pulumi_assuredworkloads_v1beta1_workload_assuredworkloads_v1beta1_args_doc}
class const WorkloadAssuredworkloadsV1beta1Args({
  /// Optional. The billing account used for the resources which are direct children of workload. This billing account is initially associated with the resources created as part of Workload creation. After the initial creation of these resources, the customer can change the assigned billing account. The resource name has the form `billingAccounts/{billing_account_id}`. For example, `billingAccounts/012345-567890-ABCDEF`.
  final pulumi.Input<String?>? billingAccount,

  /// Input only. Immutable. Settings specific to resources needed for CJIS.
  final pulumi.Input<GoogleCloudAssuredworkloadsV1beta1WorkloadCJISSettings?>?
  cjisSettings,

  /// Immutable. Compliance Regime associated with this workload.
  required final pulumi.Input<WorkloadComplianceRegimeAssuredworkloadsV1beta1>
  complianceRegime,

  /// The user-assigned display name of the Workload. When present it must be between 4 to 30 characters. Allowed characters are: lowercase and uppercase letters, numbers, hyphen, and spaces. Example: My Workload
  required final pulumi.Input<String> displayName,

  /// Optional. Indicates the sovereignty status of the given workload. Currently meant to be used by Europe/Canada customers.
  final pulumi.Input<bool?>? enableSovereignControls,

  /// Optional. ETag of the workload, it is calculated on the basis of the Workload contents. It will be used in Update & Delete operations.
  final pulumi.Input<String?>? etag,

  /// Optional. A identifier associated with the workload and underlying projects which allows for the break down of billing costs for a workload. The value provided for the identifier will add a label to the workload and contained projects with the identifier as the value.
  final pulumi.Input<String?>? externalId,

  /// Input only. Immutable. Settings specific to resources needed for FedRAMP High.
  final pulumi.Input<
    GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampHighSettings?
  >?
  fedrampHighSettings,

  /// Input only. Immutable. Settings specific to resources needed for FedRAMP Moderate.
  final pulumi.Input<
    GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettings?
  >?
  fedrampModerateSettings,

  /// Input only. Immutable. Settings specific to resources needed for IL4.
  final pulumi.Input<GoogleCloudAssuredworkloadsV1beta1WorkloadIL4Settings?>?
  il4Settings,

  /// Input only. Settings used to create a CMEK crypto key. When set, a project with a KMS CMEK key is provisioned. This field is deprecated as of Feb 28, 2022. In order to create a Keyring, callers should specify, ENCRYPTION_KEYS_PROJECT or KEYRING in ResourceSettings.resource_type field.
  final pulumi.Input<GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings?>?
  kmsSettings,

  /// Optional. Labels applied to the workload.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. The resource name of the workload. Format: organizations/{organization}/locations/{location}/workloads/{workload} Read-only.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Optional. Partner regime associated with this workload.
  final pulumi.Input<WorkloadPartnerAssuredworkloadsV1beta1?>? partner,

  /// Optional. Permissions granted to the AW Partner SA account for the customer workload
  final pulumi.Input<
    GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissions?
  >?
  partnerPermissions,

  /// Input only. The parent resource for the resources managed by this Assured Workload. May be either empty or a folder resource which is a child of the Workload parent. If not specified all resources are created under the parent organization. Format: folders/{folder_id}
  final pulumi.Input<String?>? provisionedResourcesParent,

  /// Input only. Resource properties that are used to customize workload resources. These properties (such as custom project id) will be used to create workload resources if possible. This field is optional.
  final pulumi.Input<
    List<GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettings>?
  >?
  resourceSettings,

  /// Optional. Indicates whether the e-mail notification for a violation is enabled for a workload. This value will be by default True, and if not present will be considered as true. This should only be updated via updateWorkload call. Any Changes to this field during the createWorkload call will not be honored. This will always be true while creating the workload.
  final pulumi.Input<bool?>? violationNotificationsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccount': ?billingAccount,
      'cjisSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadCJISSettings,
            Map<String, dynamic>
          >(cjisSettings, (value) => value.toMap()),
      'complianceRegime':
          pulumi.Input.mapInputValue<
            WorkloadComplianceRegimeAssuredworkloadsV1beta1,
            String
          >(complianceRegime, (value) => value.wireValue),
      'displayName': displayName,
      'enableSovereignControls': ?enableSovereignControls,
      'etag': ?etag,
      'externalId': ?externalId,
      'fedrampHighSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampHighSettings,
            Map<String, dynamic>
          >(fedrampHighSettings, (value) => value.toMap()),
      'fedrampModerateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettings,
            Map<String, dynamic>
          >(fedrampModerateSettings, (value) => value.toMap()),
      'il4Settings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadIL4Settings,
            Map<String, dynamic>
          >(il4Settings, (value) => value.toMap()),
      'kmsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings,
            Map<String, dynamic>
          >(kmsSettings, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'organizationId': organizationId,
      'partner':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadPartnerAssuredworkloadsV1beta1,
            String
          >(partner, (value) => value.wireValue),
      'partnerPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissions,
            Map<String, dynamic>
          >(partnerPermissions, (value) => value.toMap()),
      'provisionedResourcesParent': ?provisionedResourcesParent,
      'resourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettings>,
            List<Map<String, dynamic>>
          >(
            resourceSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'violationNotificationsEnabled': ?violationNotificationsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccount: pulumi.decodeOptionalInput(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      cjisSettings: pulumi.decodeOptionalObjectInput(
        map['cjisSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadCJISSettings.fromMap,
      ),
      complianceRegime: pulumi.decodeEnumInput(
        map['complianceRegime'],
        WorkloadComplianceRegimeAssuredworkloadsV1beta1.fromValue,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableSovereignControls: pulumi.decodeOptionalInput(
        map['enableSovereignControls'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      fedrampHighSettings: pulumi.decodeOptionalObjectInput(
        map['fedrampHighSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampHighSettings.fromMap,
      ),
      fedrampModerateSettings: pulumi.decodeOptionalObjectInput(
        map['fedrampModerateSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettings
            .fromMap,
      ),
      il4Settings: pulumi.decodeOptionalObjectInput(
        map['il4Settings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadIL4Settings.fromMap,
      ),
      kmsSettings: pulumi.decodeOptionalObjectInput(
        map['kmsSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partner: pulumi.decodeEnumOptionalInput(
        map['partner'],
        WorkloadPartnerAssuredworkloadsV1beta1.fromValue,
      ),
      partnerPermissions: pulumi.decodeOptionalObjectInput(
        map['partnerPermissions'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadPartnerPermissions.fromMap,
      ),
      provisionedResourcesParent: pulumi.decodeOptionalInput(
        map['provisionedResourcesParent'],
        pulumi.decodeString,
      ),
      resourceSettings: pulumi.decodeOptionalInput(
        map['resourceSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettings.fromMap,
        ),
      ),
      violationNotificationsEnabled: pulumi.decodeOptionalInput(
        map['violationNotificationsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
