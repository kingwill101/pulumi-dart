// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_association_info.dart';
import 'google_cloud_channel_v1_commitment_settings.dart';
import 'google_cloud_channel_v1_parameter.dart';

/// {@template pulumi_cloudchannel_v1_entitlement_args_doc}
/// The set of arguments for Entitlement.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_entitlement_args_doc}
class const EntitlementArgs({
  required final pulumi.Input<String> accountId,

  /// Association information to other entitlements.
  final pulumi.Input<GoogleCloudChannelV1AssociationInfo?>? associationInfo,

  /// Optional. The billing account resource name that is used to pay for this entitlement.
  final pulumi.Input<String?>? billingAccount,

  /// Commitment settings for a commitment-based Offer. Required for commitment based offers.
  final pulumi.Input<GoogleCloudChannelV1CommitmentSettings?>?
  commitmentSettings,
  required final pulumi.Input<String> customerId,

  /// The offer resource name for which the entitlement is to be created. Takes the form: accounts/{account_id}/offers/{offer_id}.
  required final pulumi.Input<String> offer,

  /// Extended entitlement parameters. When creating an entitlement, valid parameter names and values are defined in the Offer.parameter_definitions. For Google Workspace, the following Parameters may be accepted as input: - max_units: The maximum assignable units for a flexible offer OR - num_units: The total commitment for commitment-based offers The response may additionally include the following output-only Parameters: - assigned_units: The number of licenses assigned to users. For Google Cloud billing subaccounts, the following Parameter may be accepted as input: - display_name: The display name of the billing subaccount.
  final pulumi.Input<List<GoogleCloudChannelV1Parameter>?>? parameters,

  /// Optional. This purchase order (PO) information is for resellers to use for their company tracking usage. If a purchaseOrderId value is given, it appears in the API responses and shows up in the invoice. The property accepts up to 80 plain text characters. This is only supported for Google Workspace entitlements.
  final pulumi.Input<String?>? purchaseOrderId,

  /// Optional. You can specify an optional unique request ID, and if you need to retry your request, the server will know to ignore the request if it's complete. For example, you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if it received the original operation with the same request ID. If it did, it will ignore the second request. The request ID must be a valid [UUID](https://tools.ietf.org/html/rfc4122) with the exception that zero UUID is not supported (`00000000-0000-0000-0000-000000000000`).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'associationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1AssociationInfo,
            Map<String, dynamic>
          >(associationInfo, (value) => value.toMap()),
      'billingAccount': ?billingAccount,
      'commitmentSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1CommitmentSettings,
            Map<String, dynamic>
          >(commitmentSettings, (value) => value.toMap()),
      'customerId': customerId,
      'offer': offer,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudChannelV1Parameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudChannelV1Parameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'purchaseOrderId': ?purchaseOrderId,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      associationInfo: pulumi.decodeOptionalObjectInput(
        map['associationInfo'],
        GoogleCloudChannelV1AssociationInfo.fromMap,
      ),
      billingAccount: pulumi.decodeOptionalInput(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      commitmentSettings: pulumi.decodeOptionalObjectInput(
        map['commitmentSettings'],
        GoogleCloudChannelV1CommitmentSettings.fromMap,
      ),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudChannelV1Parameter.fromMap,
        ),
      ),
      purchaseOrderId: pulumi.decodeOptionalInput(
        map['purchaseOrderId'],
        pulumi.decodeString,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
