// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_plan.dart';
import 'billing_profile_properties_bill_to.dart';
import 'billing_profile_properties_current_payment_term.dart';
import 'billing_profile_properties_indirect_relationship_info.dart';
import 'billing_profile_properties_ship_to.dart';
import 'billing_profile_properties_sold_to.dart';

/// A billing profile.
class const BillingProfileProperties({
  /// Billing address.
  final pulumi.Input<BillingProfilePropertiesBillTo?>? billTo,

  /// The current payment term of the billing profile.
  final pulumi.Input<BillingProfilePropertiesCurrentPaymentTerm?>?
  currentPaymentTerm,

  /// The name of the billing profile.
  final pulumi.Input<String?>? displayName,

  /// Information about the enabled azure plans.
  final pulumi.Input<List<AzurePlan>?>? enabledAzurePlans,

  /// Identifies the billing profile that is linked to another billing profile in indirect purchase motion.
  final pulumi.Input<BillingProfilePropertiesIndirectRelationshipInfo?>?
  indirectRelationshipInfo,

  /// Flag controlling whether the invoices for the billing profile are sent through email.
  final pulumi.Input<bool?>? invoiceEmailOptIn,

  /// The list of email addresses to receive invoices by email for the billing profile.
  final pulumi.Input<List<String>?>? invoiceRecipients,

  /// The default purchase order number that will appear on the invoices generated for the billing profile.
  final pulumi.Input<String?>? poNumber,

  /// The default address where the products are shipped, or the services are being used. If a ship to is not specified for a product or a subscription, then this address will be used.
  final pulumi.Input<BillingProfilePropertiesShipTo?>? shipTo,

  /// The address of the individual or organization that is responsible for the billing account.
  final pulumi.Input<BillingProfilePropertiesSoldTo?>? soldTo,

  /// Dictionary of metadata associated with the resource. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesBillTo,
            Map<String, dynamic>
          >(billTo, (value) => value.toMap()),
      'currentPaymentTerm':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesCurrentPaymentTerm,
            Map<String, dynamic>
          >(currentPaymentTerm, (value) => value.toMap()),
      'displayName': ?displayName,
      'enabledAzurePlans':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzurePlan>,
            List<Map<String, dynamic>>
          >(
            enabledAzurePlans,
            (value) => pulumi.Input.encodeList<AzurePlan, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'indirectRelationshipInfo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesIndirectRelationshipInfo,
            Map<String, dynamic>
          >(indirectRelationshipInfo, (value) => value.toMap()),
      'invoiceEmailOptIn': ?invoiceEmailOptIn,
      'invoiceRecipients': ?invoiceRecipients,
      'poNumber': ?poNumber,
      'shipTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesShipTo,
            Map<String, dynamic>
          >(shipTo, (value) => value.toMap()),
      'soldTo':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfilePropertiesSoldTo,
            Map<String, dynamic>
          >(soldTo, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billTo: pulumi.decodeOptionalObjectInput(
        map['billTo'],
        BillingProfilePropertiesBillTo.fromMap,
      ),
      currentPaymentTerm: pulumi.decodeOptionalObjectInput(
        map['currentPaymentTerm'],
        BillingProfilePropertiesCurrentPaymentTerm.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabledAzurePlans: pulumi.decodeOptionalInput(
        map['enabledAzurePlans'],
        (value) => pulumi.decodeObjectList(value, AzurePlan.fromMap),
      ),
      indirectRelationshipInfo: pulumi.decodeOptionalObjectInput(
        map['indirectRelationshipInfo'],
        BillingProfilePropertiesIndirectRelationshipInfo.fromMap,
      ),
      invoiceEmailOptIn: pulumi.decodeOptionalInput(
        map['invoiceEmailOptIn'],
        pulumi.decodeBool,
      ),
      invoiceRecipients: pulumi.decodeOptionalInput(
        map['invoiceRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      poNumber: pulumi.decodeOptionalInput(
        map['poNumber'],
        pulumi.decodeString,
      ),
      shipTo: pulumi.decodeOptionalObjectInput(
        map['shipTo'],
        BillingProfilePropertiesShipTo.fromMap,
      ),
      soldTo: pulumi.decodeOptionalObjectInput(
        map['soldTo'],
        BillingProfilePropertiesSoldTo.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
