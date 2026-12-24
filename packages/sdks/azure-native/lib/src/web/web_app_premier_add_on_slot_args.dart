// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_premier_add_on_slot_args_doc}
/// The set of arguments for WebAppPremierAddOnSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_premier_add_on_slot_args_doc}
class const WebAppPremierAddOnSlotArgs({
  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Premier add on Marketplace offer.
  final pulumi.Input<String?>? marketplaceOffer,

  /// Premier add on Marketplace publisher.
  final pulumi.Input<String?>? marketplacePublisher,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Add-on name.
  final pulumi.Input<String?>? premierAddOnName,

  /// Premier add on Product.
  final pulumi.Input<String?>? product,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Premier add on SKU.
  final pulumi.Input<String?>? sku,

  /// Name of the deployment slot. If a slot is not specified, the API will get the named add-on for the production slot.
  required final pulumi.Input<String> slot,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Premier add on Vendor.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'location': ?location,
      'marketplaceOffer': ?marketplaceOffer,
      'marketplacePublisher': ?marketplacePublisher,
      'name': name,
      'premierAddOnName': ?premierAddOnName,
      'product': ?product,
      'resourceGroupName': resourceGroupName,
      'sku': ?sku,
      'slot': slot,
      'tags': ?tags,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      marketplaceOffer: pulumi.decodeOptionalInput(
        map['marketplaceOffer'],
        pulumi.decodeString,
      ),
      marketplacePublisher: pulumi.decodeOptionalInput(
        map['marketplacePublisher'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      premierAddOnName: pulumi.decodeOptionalInput(
        map['premierAddOnName'],
        pulumi.decodeString,
      ),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
