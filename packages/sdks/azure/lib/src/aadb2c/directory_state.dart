// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Directory resources.
class const DirectoryState({
  /// The type of billing for the AAD B2C tenant. Possible values include: `MAU` or `Auths`.
  final pulumi.Input<String?>? billingType,

  /// Country code of the B2C tenant. The `countryCode` should be valid for the specified `dataResidencyLocation`. See [official docs](https://aka.ms/B2CDataResidency) for valid country codes. Required when creating a new resource. Changing this forces a new AAD B2C Directory to be created.
  final pulumi.Input<String?>? countryCode,

  /// Location in which the B2C tenant is hosted and data resides. The `dataResidencyLocation` should be valid for the specified `countryCode`. See [official docs](https://aka.ms/B2CDataResidenc) for more information. Changing this forces a new AAD B2C Directory to be created. Possible values are `Asia Pacific`, `Australia`, `Europe`, `Global` and `United States`.
  final pulumi.Input<String?>? dataResidencyLocation,

  /// The initial display name of the B2C tenant. Required when creating a new resource. Changing this forces a new AAD B2C Directory to be created.
  final pulumi.Input<String?>? displayName,

  /// Domain name of the B2C tenant, including the `.onmicrosoft.com` suffix. Changing this forces a new AAD B2C Directory to be created.
  final pulumi.Input<String?>? domainName,

  /// The date from which the billing type took effect. May not be populated until after the first billing cycle.
  final pulumi.Input<String?>? effectiveStartDate,

  /// The name of the Resource Group where the AAD B2C Directory should exist. Changing this forces a new AAD B2C Directory to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Billing SKU for the B2C tenant. Must be one of: `PremiumP1` or `PremiumP2` (`Standard` is not supported). See [official docs](https://aka.ms/b2cBilling) for more information.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the AAD B2C Directory.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Tenant ID for the AAD B2C tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': ?billingType,
      'countryCode': ?countryCode,
      'dataResidencyLocation': ?dataResidencyLocation,
      'displayName': ?displayName,
      'domainName': ?domainName,
      'effectiveStartDate': ?effectiveStartDate,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeOptionalInput(
        map['billingType'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeOptionalInput(
        map['countryCode'],
        pulumi.decodeString,
      ),
      dataResidencyLocation: pulumi.decodeOptionalInput(
        map['dataResidencyLocation'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      effectiveStartDate: pulumi.decodeOptionalInput(
        map['effectiveStartDate'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
