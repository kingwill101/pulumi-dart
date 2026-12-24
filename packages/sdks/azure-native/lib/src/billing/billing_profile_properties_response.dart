// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_plan_response.dart';
import 'billing_profile_properties_bill_to_response.dart';
import 'billing_profile_properties_current_payment_term_response.dart';
import 'billing_profile_properties_indirect_relationship_info_response.dart';
import 'billing_profile_properties_ship_to_response.dart';
import 'billing_profile_properties_sold_to_response.dart';
import 'payment_term_response.dart';
import 'spending_limit_details_response.dart';

/// A billing profile.
class const BillingProfilePropertiesResponse({
  /// Billing address.
  final pulumi.Input<BillingProfilePropertiesBillToResponse?>? billTo,

  /// Identifies the billing relationship represented by the billing profile. The billing relationship may be between Microsoft, the customer, and/or a third-party.
  required final pulumi.Input<String> billingRelationshipType,

  /// The currency in which the charges for the billing profile are billed.
  required final pulumi.Input<String> currency,

  /// The current payment term of the billing profile.
  final pulumi.Input<BillingProfilePropertiesCurrentPaymentTermResponse?>?
  currentPaymentTerm,

  /// The name of the billing profile.
  final pulumi.Input<String?>? displayName,

  /// Information about the enabled azure plans.
  final pulumi.Input<List<AzurePlanResponse>?>? enabledAzurePlans,

  /// Indicates whether user has read access to the billing profile.
  required final pulumi.Input<bool> hasReadAccess,

  /// Identifies the billing profile that is linked to another billing profile in indirect purchase motion.
  final pulumi.Input<BillingProfilePropertiesIndirectRelationshipInfoResponse?>?
  indirectRelationshipInfo,

  /// The day of the month when the invoice for the billing profile is generated.
  required final pulumi.Input<int> invoiceDay,

  /// Flag controlling whether the invoices for the billing profile are sent through email.
  final pulumi.Input<bool?>? invoiceEmailOptIn,

  /// The list of email addresses to receive invoices by email for the billing profile.
  final pulumi.Input<List<String>?>? invoiceRecipients,

  /// The other payment terms of the billing profile.
  required final pulumi.Input<List<PaymentTermResponse>> otherPaymentTerms,

  /// The default purchase order number that will appear on the invoices generated for the billing profile.
  final pulumi.Input<String?>? poNumber,

  /// The provisioning state of the resource during a long-running operation.
  required final pulumi.Input<String> provisioningState,

  /// The default address where the products are shipped, or the services are being used. If a ship to is not specified for a product or a subscription, then this address will be used.
  final pulumi.Input<BillingProfilePropertiesShipToResponse?>? shipTo,

  /// The address of the individual or organization that is responsible for the billing account.
  final pulumi.Input<BillingProfilePropertiesSoldToResponse?>? soldTo,

  /// The billing profile spending limit.
  required final pulumi.Input<String> spendingLimit,

  /// The details of billing profile spending limit.
  required final pulumi.Input<List<SpendingLimitDetailsResponse>>
  spendingLimitDetails,

  /// The status of the billing profile.
  required final pulumi.Input<String> status,

  /// Reason for the specified billing profile status.
  required final pulumi.Input<String> statusReasonCode,

  /// The system generated unique identifier for a billing profile.
  required final pulumi.Input<String> systemId,

  /// Dictionary of metadata associated with the resource. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifies the cloud environments that are associated with a billing profile. This is a system managed optional field and gets updated as the billing profile gets associated with accounts in various clouds.
  required final pulumi.Input<List<String>> targetClouds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesBillToResponse,
            Map<String, dynamic>
          >(billTo, (value) => value.toMap()),
      'billingRelationshipType': billingRelationshipType,
      'currency': currency,
      'currentPaymentTerm':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesCurrentPaymentTermResponse,
            Map<String, dynamic>
          >(currentPaymentTerm, (value) => value.toMap()),
      'displayName': ?displayName,
      'enabledAzurePlans':
          ?pulumi.Input.mapOptionalInputValue<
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
      'hasReadAccess': hasReadAccess,
      'indirectRelationshipInfo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesIndirectRelationshipInfoResponse,
            Map<String, dynamic>
          >(indirectRelationshipInfo, (value) => value.toMap()),
      'invoiceDay': invoiceDay,
      'invoiceEmailOptIn': ?invoiceEmailOptIn,
      'invoiceRecipients': ?invoiceRecipients,
      'otherPaymentTerms':
          pulumi.Input.mapInputValue<
            List<PaymentTermResponse>,
            List<Map<String, dynamic>>
          >(
            otherPaymentTerms,
            (value) =>
                pulumi.Input.encodeList<
                  PaymentTermResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'poNumber': ?poNumber,
      'provisioningState': provisioningState,
      'shipTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesShipToResponse,
            Map<String, dynamic>
          >(shipTo, (value) => value.toMap()),
      'soldTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesSoldToResponse,
            Map<String, dynamic>
          >(soldTo, (value) => value.toMap()),
      'spendingLimit': spendingLimit,
      'spendingLimitDetails':
          pulumi.Input.mapInputValue<
            List<SpendingLimitDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            spendingLimitDetails,
            (value) =>
                pulumi.Input.encodeList<
                  SpendingLimitDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'statusReasonCode': statusReasonCode,
      'systemId': systemId,
      'tags': ?tags,
      'targetClouds': targetClouds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billTo: pulumi.decodeOptionalObjectInput(
        map['billTo'],
        BillingProfilePropertiesBillToResponse.fromMap,
      ),
      billingRelationshipType: pulumi.decodeInput(
        map['billingRelationshipType'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      currentPaymentTerm: pulumi.decodeOptionalObjectInput(
        map['currentPaymentTerm'],
        BillingProfilePropertiesCurrentPaymentTermResponse.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabledAzurePlans: pulumi.decodeOptionalInput(
        map['enabledAzurePlans'],
        (value) => pulumi.decodeObjectList(value, AzurePlanResponse.fromMap),
      ),
      hasReadAccess: pulumi.decodeInput(
        map['hasReadAccess'],
        pulumi.decodeBool,
      ),
      indirectRelationshipInfo: pulumi.decodeOptionalObjectInput(
        map['indirectRelationshipInfo'],
        BillingProfilePropertiesIndirectRelationshipInfoResponse.fromMap,
      ),
      invoiceDay: pulumi.decodeInput(map['invoiceDay'], pulumi.decodeInt),
      invoiceEmailOptIn: pulumi.decodeOptionalInput(
        map['invoiceEmailOptIn'],
        pulumi.decodeBool,
      ),
      invoiceRecipients: pulumi.decodeOptionalInput(
        map['invoiceRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      otherPaymentTerms: pulumi.decodeInput(
        map['otherPaymentTerms'],
        (value) => pulumi.decodeObjectList(value, PaymentTermResponse.fromMap),
      ),
      poNumber: pulumi.decodeOptionalInput(
        map['poNumber'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shipTo: pulumi.decodeOptionalObjectInput(
        map['shipTo'],
        BillingProfilePropertiesShipToResponse.fromMap,
      ),
      soldTo: pulumi.decodeOptionalObjectInput(
        map['soldTo'],
        BillingProfilePropertiesSoldToResponse.fromMap,
      ),
      spendingLimit: pulumi.decodeInput(
        map['spendingLimit'],
        pulumi.decodeString,
      ),
      spendingLimitDetails: pulumi.decodeInput(
        map['spendingLimitDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          SpendingLimitDetailsResponse.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusReasonCode: pulumi.decodeInput(
        map['statusReasonCode'],
        pulumi.decodeString,
      ),
      systemId: pulumi.decodeInput(map['systemId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetClouds: pulumi.decodeInput(
        map['targetClouds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
