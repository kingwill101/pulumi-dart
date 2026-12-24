// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppPremierAddOnSlot.
class const GetWebAppPremierAddOnSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// Premier add on Marketplace offer.
  final String? marketplaceOffer,

  /// Premier add on Marketplace publisher.
  final String? marketplacePublisher,

  /// The name of the resource
  final String? name,

  /// Premier add on Product.
  final String? product,

  /// Premier add on SKU.
  final String? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Premier add on Vendor.
  final String? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'marketplaceOffer': ?marketplaceOffer,
      'marketplacePublisher': ?marketplacePublisher,
      'name': ?name,
      'product': ?product,
      'sku': ?sku,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      marketplaceOffer: pulumi.decodeOptional(
        map['marketplaceOffer'],
        pulumi.decodeString,
      ),
      marketplacePublisher: pulumi.decodeOptional(
        map['marketplacePublisher'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      product: pulumi.decodeOptional(map['product'], pulumi.decodeString),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vendor: pulumi.decodeOptional(map['vendor'], pulumi.decodeString),
    );
  }
}
