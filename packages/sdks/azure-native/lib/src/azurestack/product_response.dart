// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compatibility_response.dart';
import 'icon_uris_response.dart';
import 'product_link_response.dart';
import 'product_properties_response.dart';

/// Product information.
class const ProductResponse({
  /// The part number used for billing purposes.
  final pulumi.Input<String?>? billingPartNumber,

  /// Product compatibility with current device.
  final pulumi.Input<CompatibilityResponse?>? compatibility,

  /// The description of the product.
  final pulumi.Input<String?>? description,

  /// The display name of the product.
  final pulumi.Input<String?>? displayName,

  /// The entity tag used for optimistic concurrency when modifying the resource.
  final pulumi.Input<String?>? etag,

  /// The identifier of the gallery item corresponding to the product.
  final pulumi.Input<String?>? galleryItemIdentity,

  /// Additional links available for this product.
  final pulumi.Input<IconUrisResponse?>? iconUris,

  /// ID of the resource.
  required final pulumi.Input<String> id,

  /// The legal terms.
  final pulumi.Input<String?>? legalTerms,

  /// Additional links available for this product.
  final pulumi.Input<List<ProductLinkResponse>?>? links,

  /// Name of the resource.
  required final pulumi.Input<String> name,

  /// The offer representing the product.
  final pulumi.Input<String?>? offer,

  /// The version of the product offer.
  final pulumi.Input<String?>? offerVersion,

  /// The length of product content.
  final pulumi.Input<double?>? payloadLength,

  /// The privacy policy.
  final pulumi.Input<String?>? privacyPolicy,

  /// The kind of the product (virtualMachine or virtualMachineExtension)
  final pulumi.Input<String?>? productKind,

  /// Additional properties for the product.
  final pulumi.Input<ProductPropertiesResponse?>? productProperties,

  /// The user-friendly name of the product publisher.
  final pulumi.Input<String?>? publisherDisplayName,

  /// Publisher identifier.
  final pulumi.Input<String?>? publisherIdentifier,

  /// The product SKU.
  final pulumi.Input<String?>? sku,

  /// Type of Resource.
  required final pulumi.Input<String> type,

  /// The type of the Virtual Machine Extension.
  final pulumi.Input<String?>? vmExtensionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingPartNumber': ?billingPartNumber,
      'compatibility':
          ?pulumi.Input.mapOptionalInputValue<
            CompatibilityResponse,
            Map<String, dynamic>
          >(compatibility, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'galleryItemIdentity': ?galleryItemIdentity,
      'iconUris':
          ?pulumi.Input.mapOptionalInputValue<
            IconUrisResponse,
            Map<String, dynamic>
          >(iconUris, (value) => value.toMap()),
      'id': id,
      'legalTerms': ?legalTerms,
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductLinkResponse>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<
                  ProductLinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'offer': ?offer,
      'offerVersion': ?offerVersion,
      'payloadLength': ?payloadLength,
      'privacyPolicy': ?privacyPolicy,
      'productKind': ?productKind,
      'productProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ProductPropertiesResponse,
            Map<String, dynamic>
          >(productProperties, (value) => value.toMap()),
      'publisherDisplayName': ?publisherDisplayName,
      'publisherIdentifier': ?publisherIdentifier,
      'sku': ?sku,
      'type': type,
      'vmExtensionType': ?vmExtensionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingPartNumber: pulumi.decodeOptionalInput(
        map['billingPartNumber'],
        pulumi.decodeString,
      ),
      compatibility: pulumi.decodeOptionalObjectInput(
        map['compatibility'],
        CompatibilityResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      galleryItemIdentity: pulumi.decodeOptionalInput(
        map['galleryItemIdentity'],
        pulumi.decodeString,
      ),
      iconUris: pulumi.decodeOptionalObjectInput(
        map['iconUris'],
        IconUrisResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      legalTerms: pulumi.decodeOptionalInput(
        map['legalTerms'],
        pulumi.decodeString,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, ProductLinkResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      offer: pulumi.decodeOptionalInput(map['offer'], pulumi.decodeString),
      offerVersion: pulumi.decodeOptionalInput(
        map['offerVersion'],
        pulumi.decodeString,
      ),
      payloadLength: pulumi.decodeOptionalInput(
        map['payloadLength'],
        pulumi.decodeNumber,
      ),
      privacyPolicy: pulumi.decodeOptionalInput(
        map['privacyPolicy'],
        pulumi.decodeString,
      ),
      productKind: pulumi.decodeOptionalInput(
        map['productKind'],
        pulumi.decodeString,
      ),
      productProperties: pulumi.decodeOptionalObjectInput(
        map['productProperties'],
        ProductPropertiesResponse.fromMap,
      ),
      publisherDisplayName: pulumi.decodeOptionalInput(
        map['publisherDisplayName'],
        pulumi.decodeString,
      ),
      publisherIdentifier: pulumi.decodeOptionalInput(
        map['publisherIdentifier'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vmExtensionType: pulumi.decodeOptionalInput(
        map['vmExtensionType'],
        pulumi.decodeString,
      ),
    );
  }
}
