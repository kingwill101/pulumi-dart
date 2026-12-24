// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProductResponse({
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<List<String>?>? pricingTypes,
  final pulumi.Input<String?>? productType,
  final pulumi.Input<String?>? publisherDisplayName,
  final pulumi.Input<double?>? ratingAverage,
  final pulumi.Input<String?>? smallIconUri,
  final pulumi.Input<List<String>?>? storeFronts,
  final pulumi.Input<String?>? summary,
  final pulumi.Input<String?>? uniqueProductId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'pricingTypes': ?pricingTypes,
      'productType': ?productType,
      'publisherDisplayName': ?publisherDisplayName,
      'ratingAverage': ?ratingAverage,
      'smallIconUri': ?smallIconUri,
      'storeFronts': ?storeFronts,
      'summary': ?summary,
      'uniqueProductId': ?uniqueProductId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      pricingTypes: pulumi.decodeOptionalInput(
        map['pricingTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        pulumi.decodeString,
      ),
      publisherDisplayName: pulumi.decodeOptionalInput(
        map['publisherDisplayName'],
        pulumi.decodeString,
      ),
      ratingAverage: pulumi.decodeOptionalInput(
        map['ratingAverage'],
        pulumi.decodeNumber,
      ),
      smallIconUri: pulumi.decodeOptionalInput(
        map['smallIconUri'],
        pulumi.decodeString,
      ),
      storeFronts: pulumi.decodeOptionalInput(
        map['storeFronts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      uniqueProductId: pulumi.decodeOptionalInput(
        map['uniqueProductId'],
        pulumi.decodeString,
      ),
    );
  }
}
