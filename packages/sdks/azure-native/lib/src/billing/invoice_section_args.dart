// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invoice_section_properties.dart';

/// {@template pulumi_billing_invoice_section_args_doc}
/// The set of arguments for InvoiceSection.
/// {@endtemplate}
/// {@macro pulumi_billing_invoice_section_args_doc}
class const InvoiceSectionArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// The ID that uniquely identifies an invoice section.
  final pulumi.Input<String?>? invoiceSectionName,

  /// An invoice section.
  final pulumi.Input<InvoiceSectionProperties?>? properties,

  /// Dictionary of metadata associated with the resource. It may not be populated for all resource types. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'invoiceSectionName': ?invoiceSectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            InvoiceSectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingProfileName: pulumi.decodeInput(
        map['billingProfileName'],
        pulumi.decodeString,
      ),
      invoiceSectionName: pulumi.decodeOptionalInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        InvoiceSectionProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
