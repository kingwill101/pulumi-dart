// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDirectory.
class const GetDirectoryResult({
  /// The type of billing for the AAD B2C tenant. Possible values include: `MAU` or `Auths`.
  final String? billingType,

  /// Location in which the B2C tenant is hosted and data resides. See [official docs](https://aka.ms/B2CDataResidenc) for more information.
  final String? dataResidencyLocation,
  final String? domainName,

  /// The date from which the billing type took effect. May not be populated until after the first billing cycle.
  final String? effectiveStartDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? resourceGroupName,

  /// Billing SKU for the B2C tenant. See [official docs](https://aka.ms/b2cBilling) for more information.
  final String? skuName,

  /// A mapping of tags assigned to the AAD B2C Directory.
  final Map<String, String>? tags,

  /// The Tenant ID for the AAD B2C tenant.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': ?billingType,
      'dataResidencyLocation': ?dataResidencyLocation,
      'domainName': ?domainName,
      'effectiveStartDate': ?effectiveStartDate,
      'id': ?id,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeOptional(
        map['billingType'],
        pulumi.decodeString,
      ),
      dataResidencyLocation: pulumi.decodeOptional(
        map['dataResidencyLocation'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      effectiveStartDate: pulumi.decodeOptional(
        map['effectiveStartDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
