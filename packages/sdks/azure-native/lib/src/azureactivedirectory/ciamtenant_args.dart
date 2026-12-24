// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ciamresource_sku.dart';
import 'create_ciamtenant_properties.dart';

/// {@template pulumi_azureactivedirectory_ciamtenant_args_doc}
/// The set of arguments for CIAMTenant.
/// {@endtemplate}
/// {@macro pulumi_azureactivedirectory_ciamtenant_args_doc}
class const CIAMTenantArgs({
  /// These properties are used to create the Azure AD for customers tenant. These properties are not part of the Azure resource.
  required final pulumi.Input<CreateCIAMTenantProperties>
  createTenantProperties,

  /// The location in which the resource is hosted and data resides. Can be one of 'United States', 'Europe', 'Asia Pacific', or 'Australia'. Refer to [this documentation](https://aka.ms/ciam-data-location) for more information.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The initial sub domain of the tenant.
  final pulumi.Input<String?>? resourceName,

  /// SKU properties of the Azure AD for customers tenant. Learn more about Azure AD for customers billing at [https://aka.ms/ciambilling](https://aka.ms/ciambilling).
  required final pulumi.Input<CIAMResourceSKU> sku,

  /// Resource Tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// An identifier of the Azure AD for customers tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTenantProperties':
          pulumi.Input.mapInputValue<
            CreateCIAMTenantProperties,
            Map<String, dynamic>
          >(createTenantProperties, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'sku': pulumi.Input.mapInputValue<CIAMResourceSKU, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTenantProperties: pulumi.decodeObjectInput(
        map['createTenantProperties'],
        CreateCIAMTenantProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], CIAMResourceSKU.fromMap),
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
