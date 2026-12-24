// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMcaAccountScope.
class const GetMcaAccountScopeResult({
  final String? billingAccountName,
  final String? billingProfileName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? invoiceSectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': ?billingAccountName,
      'billingProfileName': ?billingProfileName,
      'id': ?id,
      'invoiceSectionName': ?invoiceSectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeOptional(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingProfileName: pulumi.decodeOptional(
        map['billingProfileName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invoiceSectionName: pulumi.decodeOptional(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
