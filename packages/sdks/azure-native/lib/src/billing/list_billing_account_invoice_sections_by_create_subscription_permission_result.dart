// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invoice_section_with_create_sub_permission_response.dart';

/// Result data returned by listBillingAccountInvoiceSectionsByCreateSubscriptionPermission.
class const ListBillingAccountInvoiceSectionsByCreateSubscriptionPermissionResult({
  /// The link to the next page of items
  final String? nextLink,

  /// The InvoiceSectionWithCreateSubPermission items on this page
  final List<InvoiceSectionWithCreateSubPermissionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InvoiceSectionWithCreateSubPermissionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          InvoiceSectionWithCreateSubPermissionResponse.fromMap,
        ),
      ),
    );
  }
}
