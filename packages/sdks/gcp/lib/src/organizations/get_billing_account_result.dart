// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBillingAccount.
class const GetBillingAccountResult({
  final String? billingAccount,

  /// The currency code of the billing account, e.g. `USD`.
  final String? currencyCode,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? lookupProjects,

  /// The resource name of the billing account in the form `billingAccounts/{billing_account_id}`.
  final String? name,
  final bool? open,

  /// The IDs of any projects associated with the billing account. `lookupProjects` must not be false
  /// for this to be populated.
  final List<String>? projectIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccount': ?billingAccount,
      'currencyCode': ?currencyCode,
      'displayName': ?displayName,
      'id': ?id,
      'lookupProjects': ?lookupProjects,
      'name': ?name,
      'open': ?open,
      'projectIds': ?projectIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccount: pulumi.decodeOptional(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      currencyCode: pulumi.decodeOptional(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lookupProjects: pulumi.decodeOptional(
        map['lookupProjects'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      open: pulumi.decodeOptional(map['open'], pulumi.decodeBool),
      projectIds: pulumi.decodeOptional(
        map['projectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
