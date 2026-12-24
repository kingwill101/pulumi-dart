// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compatibility_response.dart';
import 'icon_uris_response.dart';
import 'product_link_response.dart';
import 'product_properties_response.dart';

/// Result data returned by getProduct.
class const GetProductResult({
  /// The part number used for billing purposes.
  final String? billingPartNumber,

  /// Product compatibility with current device.
  final CompatibilityResponse? compatibility,

  /// The description of the product.
  final String? description,

  /// The display name of the product.
  final String? displayName,

  /// The entity tag used for optimistic concurrency when modifying the resource.
  final String? etag,

  /// The identifier of the gallery item corresponding to the product.
  final String? galleryItemIdentity,

  /// Additional links available for this product.
  final IconUrisResponse? iconUris,

  /// ID of the resource.
  final String? id,

  /// The legal terms.
  final String? legalTerms,

  /// Additional links available for this product.
  final List<ProductLinkResponse>? links,

  /// Name of the resource.
  final String? name,

  /// The offer representing the product.
  final String? offer,

  /// The version of the product offer.
  final String? offerVersion,

  /// The length of product content.
  final double? payloadLength,

  /// The privacy policy.
  final String? privacyPolicy,

  /// The kind of the product (virtualMachine or virtualMachineExtension)
  final String? productKind,

  /// Additional properties for the product.
  final ProductPropertiesResponse? productProperties,

  /// The user-friendly name of the product publisher.
  final String? publisherDisplayName,

  /// Publisher identifier.
  final String? publisherIdentifier,

  /// The product SKU.
  final String? sku,

  /// Type of Resource.
  final String? type,

  /// The type of the Virtual Machine Extension.
  final String? vmExtensionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingPartNumber': ?billingPartNumber,
      'compatibility': ?compatibility?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'galleryItemIdentity': ?galleryItemIdentity,
      'iconUris': ?iconUris?.toMap(),
      'id': ?id,
      'legalTerms': ?legalTerms,
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ProductLinkResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'offer': ?offer,
      'offerVersion': ?offerVersion,
      'payloadLength': ?payloadLength,
      'privacyPolicy': ?privacyPolicy,
      'productKind': ?productKind,
      'productProperties': ?productProperties?.toMap(),
      'publisherDisplayName': ?publisherDisplayName,
      'publisherIdentifier': ?publisherIdentifier,
      'sku': ?sku,
      'type': ?type,
      'vmExtensionType': ?vmExtensionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingPartNumber: pulumi.decodeOptional(
        map['billingPartNumber'],
        pulumi.decodeString,
      ),
      compatibility: pulumi.decodeNullableObject(
        map['compatibility'],
        CompatibilityResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      galleryItemIdentity: pulumi.decodeOptional(
        map['galleryItemIdentity'],
        pulumi.decodeString,
      ),
      iconUris: pulumi.decodeNullableObject(
        map['iconUris'],
        IconUrisResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      legalTerms: pulumi.decodeOptional(map['legalTerms'], pulumi.decodeString),
      links: pulumi.decodeOptional(
        map['links'],
        (value) => pulumi.decodeObjectList(value, ProductLinkResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offer: pulumi.decodeOptional(map['offer'], pulumi.decodeString),
      offerVersion: pulumi.decodeOptional(
        map['offerVersion'],
        pulumi.decodeString,
      ),
      payloadLength: pulumi.decodeOptional(
        map['payloadLength'],
        pulumi.decodeNumber,
      ),
      privacyPolicy: pulumi.decodeOptional(
        map['privacyPolicy'],
        pulumi.decodeString,
      ),
      productKind: pulumi.decodeOptional(
        map['productKind'],
        pulumi.decodeString,
      ),
      productProperties: pulumi.decodeNullableObject(
        map['productProperties'],
        ProductPropertiesResponse.fromMap,
      ),
      publisherDisplayName: pulumi.decodeOptional(
        map['publisherDisplayName'],
        pulumi.decodeString,
      ),
      publisherIdentifier: pulumi.decodeOptional(
        map['publisherIdentifier'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmExtensionType: pulumi.decodeOptional(
        map['vmExtensionType'],
        pulumi.decodeString,
      ),
    );
  }
}
