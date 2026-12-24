// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_plan_response.dart';

/// Invoice section properties with create subscription permission.
class const InvoiceSectionWithCreateSubPermissionResponse({
  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileDisplayName,

  /// The fully qualified ID that uniquely identifies a billing profile.
  required final pulumi.Input<String> billingProfileId,

  /// The billing profile spending limit.
  required final pulumi.Input<String> billingProfileSpendingLimit,

  /// The status of the billing profile.
  required final pulumi.Input<String> billingProfileStatus,

  /// Reason for the specified billing profile status.
  required final pulumi.Input<String> billingProfileStatusReasonCode,

  /// The system generated unique identifier for a billing profile.
  required final pulumi.Input<String> billingProfileSystemId,

  /// Enabled azure plans for the associated billing profile.
  required final pulumi.Input<List<AzurePlanResponse>> enabledAzurePlans,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionDisplayName,

  /// The fully qualified ID that uniquely identifies an invoice section.
  required final pulumi.Input<String> invoiceSectionId,

  /// The system generated unique identifier for an invoice section.
  required final pulumi.Input<String> invoiceSectionSystemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingProfileDisplayName': billingProfileDisplayName,
      'billingProfileId': billingProfileId,
      'billingProfileSpendingLimit': billingProfileSpendingLimit,
      'billingProfileStatus': billingProfileStatus,
      'billingProfileStatusReasonCode': billingProfileStatusReasonCode,
      'billingProfileSystemId': billingProfileSystemId,
      'enabledAzurePlans':
          pulumi.Input.mapInputValue<
            List<AzurePlanResponse>,
            List<Map<String, dynamic>>
          >(
            enabledAzurePlans,
            (value) =>
                pulumi.Input.encodeList<
                  AzurePlanResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'invoiceSectionDisplayName': invoiceSectionDisplayName,
      'invoiceSectionId': invoiceSectionId,
      'invoiceSectionSystemId': invoiceSectionSystemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingProfileDisplayName: pulumi.decodeInput(
        map['billingProfileDisplayName'],
        pulumi.decodeString,
      ),
      billingProfileId: pulumi.decodeInput(
        map['billingProfileId'],
        pulumi.decodeString,
      ),
      billingProfileSpendingLimit: pulumi.decodeInput(
        map['billingProfileSpendingLimit'],
        pulumi.decodeString,
      ),
      billingProfileStatus: pulumi.decodeInput(
        map['billingProfileStatus'],
        pulumi.decodeString,
      ),
      billingProfileStatusReasonCode: pulumi.decodeInput(
        map['billingProfileStatusReasonCode'],
        pulumi.decodeString,
      ),
      billingProfileSystemId: pulumi.decodeInput(
        map['billingProfileSystemId'],
        pulumi.decodeString,
      ),
      enabledAzurePlans: pulumi.decodeInput(
        map['enabledAzurePlans'],
        (value) => pulumi.decodeObjectList(value, AzurePlanResponse.fromMap),
      ),
      invoiceSectionDisplayName: pulumi.decodeInput(
        map['invoiceSectionDisplayName'],
        pulumi.decodeString,
      ),
      invoiceSectionId: pulumi.decodeInput(
        map['invoiceSectionId'],
        pulumi.decodeString,
      ),
      invoiceSectionSystemId: pulumi.decodeInput(
        map['invoiceSectionSystemId'],
        pulumi.decodeString,
      ),
    );
  }
}
