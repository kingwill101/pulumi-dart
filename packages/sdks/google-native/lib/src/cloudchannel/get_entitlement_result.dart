// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_association_info_response.dart';
import 'google_cloud_channel_v1_commitment_settings_response.dart';
import 'google_cloud_channel_v1_parameter_response.dart';
import 'google_cloud_channel_v1_provisioned_service_response.dart';
import 'google_cloud_channel_v1_trial_settings_response.dart';

/// Result data returned by getEntitlement.
class const GetEntitlementResult({
  /// Association information to other entitlements.
  final GoogleCloudChannelV1AssociationInfoResponse? associationInfo,

  /// Optional. The billing account resource name that is used to pay for this entitlement.
  final String? billingAccount,

  /// Commitment settings for a commitment-based Offer. Required for commitment based offers.
  final GoogleCloudChannelV1CommitmentSettingsResponse? commitmentSettings,

  /// The time at which the entitlement is created.
  final String? createTime,

  /// Resource name of an entitlement in the form: accounts/{account_id}/customers/{customer_id}/entitlements/{entitlement_id}.
  final String? name,

  /// The offer resource name for which the entitlement is to be created. Takes the form: accounts/{account_id}/offers/{offer_id}.
  final String? offer,

  /// Extended entitlement parameters. When creating an entitlement, valid parameter names and values are defined in the Offer.parameter_definitions. For Google Workspace, the following Parameters may be accepted as input: - max_units: The maximum assignable units for a flexible offer OR - num_units: The total commitment for commitment-based offers The response may additionally include the following output-only Parameters: - assigned_units: The number of licenses assigned to users. For Google Cloud billing subaccounts, the following Parameter may be accepted as input: - display_name: The display name of the billing subaccount.
  final List<GoogleCloudChannelV1ParameterResponse>? parameters,

  /// Service provisioning details for the entitlement.
  final GoogleCloudChannelV1ProvisionedServiceResponse? provisionedService,

  /// Current provisioning state of the entitlement.
  final String? provisioningState,

  /// Optional. This purchase order (PO) information is for resellers to use for their company tracking usage. If a purchaseOrderId value is given, it appears in the API responses and shows up in the invoice. The property accepts up to 80 plain text characters. This is only supported for Google Workspace entitlements.
  final String? purchaseOrderId,

  /// Enumerable of all current suspension reasons for an entitlement.
  final List<String>? suspensionReasons,

  /// Settings for trial offers.
  final GoogleCloudChannelV1TrialSettingsResponse? trialSettings,

  /// The time at which the entitlement is updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationInfo': ?associationInfo?.toMap(),
      'billingAccount': ?billingAccount,
      'commitmentSettings': ?commitmentSettings?.toMap(),
      'createTime': ?createTime,
      'name': ?name,
      'offer': ?offer,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudChannelV1ParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisionedService': ?provisionedService?.toMap(),
      'provisioningState': ?provisioningState,
      'purchaseOrderId': ?purchaseOrderId,
      'suspensionReasons': ?suspensionReasons,
      'trialSettings': ?trialSettings?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationInfo: pulumi.decodeNullableObject(
        map['associationInfo'],
        GoogleCloudChannelV1AssociationInfoResponse.fromMap,
      ),
      billingAccount: pulumi.decodeOptional(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      commitmentSettings: pulumi.decodeNullableObject(
        map['commitmentSettings'],
        GoogleCloudChannelV1CommitmentSettingsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offer: pulumi.decodeOptional(map['offer'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudChannelV1ParameterResponse.fromMap,
        ),
      ),
      provisionedService: pulumi.decodeNullableObject(
        map['provisionedService'],
        GoogleCloudChannelV1ProvisionedServiceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      purchaseOrderId: pulumi.decodeOptional(
        map['purchaseOrderId'],
        pulumi.decodeString,
      ),
      suspensionReasons: pulumi.decodeOptional(
        map['suspensionReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trialSettings: pulumi.decodeNullableObject(
        map['trialSettings'],
        GoogleCloudChannelV1TrialSettingsResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
