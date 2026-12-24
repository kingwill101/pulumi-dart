// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'b2_cresource_skuresponse.dart';
import 'b2_ctenant_resource_properties_response_billing_config.dart';
import 'system_data_response.dart';

/// Result data returned by getB2CTenant.
class const GetB2CTenantResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The billing configuration for the tenant.
  final B2CTenantResourcePropertiesResponseBillingConfig? billingConfig,

  /// An identifier that represents the Azure AD B2C tenant resource.
  final String? id,

  /// Enable GoLocal add-on to store data at rest in the specific Geo. Refer to [aka.ms/B2CDataResidency](https://aka.ms/B2CDataResidency) to see local data residency options.
  final bool? isGoLocalTenant,

  /// The location in which the resource is hosted and data resides. Can be one of 'United States', 'Europe', 'Asia Pacific', or 'Australia'. Refer to [this documentation](https://aka.ms/B2CDataResidency) for more information.
  final String? location,

  /// The name of the Azure AD B2C tenant resource.
  final String? name,

  /// SKU properties of the Azure AD B2C tenant. Learn more about Azure AD B2C billing at [aka.ms/b2cBilling](https://aka.ms/b2cBilling).
  final B2CResourceSKUResponse? sku,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource Tags
  final Map<String, String>? tags,

  /// An identifier of the Azure AD B2C tenant.
  final String? tenantId,

  /// The type of the B2C tenant resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'billingConfig': ?billingConfig?.toMap(),
      'id': ?id,
      'isGoLocalTenant': ?isGoLocalTenant,
      'location': ?location,
      'name': ?name,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingConfig: pulumi.decodeNullableObject(
        map['billingConfig'],
        B2CTenantResourcePropertiesResponseBillingConfig.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isGoLocalTenant: pulumi.decodeOptional(
        map['isGoLocalTenant'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        B2CResourceSKUResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
