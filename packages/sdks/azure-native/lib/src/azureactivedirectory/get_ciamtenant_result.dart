// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ciamresource_skuresponse.dart';
import 'create_ciamtenant_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCIAMTenant.
class const GetCIAMTenantResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The type of billing. Will be MAU for all new customers. Cannot be changed if value is 'MAU'. Learn more about Azure AD for customers billing at [aka.ms/b2cBilling](https://aka.ms/b2cbilling).
  final String? billingType,

  /// These properties are used to create the Azure AD for customers tenant. These properties are not part of the Azure resource.
  final CreateCIAMTenantPropertiesResponse? createTenantProperties,

  /// The domain name of the tenant
  final String? domainName,

  /// The data from which the billing type took effect
  final String? effectiveStartDateUtc,

  /// An identifier that represents the Azure AD for customers tenant resource.
  final String? id,

  /// The location in which the resource is hosted and data resides. Can be one of 'United States', 'Europe', 'Asia Pacific', or 'Australia'. Refer to [this documentation](https://aka.ms/ciam-data-location) for more information.
  final String? location,

  /// The name of the Azure AD for customers tenant resource.
  final String? name,
  final String? provisioningState,

  /// SKU properties of the Azure AD for customers tenant. Learn more about Azure AD for customers billing at [https://aka.ms/ciambilling](https://aka.ms/ciambilling).
  final CIAMResourceSKUResponse? sku,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource Tags
  final Map<String, String>? tags,

  /// An identifier of the Azure AD for customers tenant.
  final String? tenantId,

  /// The type of the Azure AD for customers tenant resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'billingType': ?billingType,
      'createTenantProperties': ?createTenantProperties?.toMap(),
      'domainName': ?domainName,
      'effectiveStartDateUtc': ?effectiveStartDateUtc,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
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
      billingType: pulumi.decodeOptional(
        map['billingType'],
        pulumi.decodeString,
      ),
      createTenantProperties: pulumi.decodeNullableObject(
        map['createTenantProperties'],
        CreateCIAMTenantPropertiesResponse.fromMap,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      effectiveStartDateUtc: pulumi.decodeOptional(
        map['effectiveStartDateUtc'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        CIAMResourceSKUResponse.fromMap,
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
