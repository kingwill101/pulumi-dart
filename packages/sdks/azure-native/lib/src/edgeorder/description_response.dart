// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_response.dart';

/// Description related properties of a product system.
class const DescriptionResponse({
  /// Attributes for the product system.
  required final pulumi.Input<List<String>> attributes,

  /// Type of description.
  required final pulumi.Input<String> descriptionType,

  /// Keywords for the product system.
  required final pulumi.Input<List<String>> keywords,

  /// Links for the product system.
  required final pulumi.Input<List<LinkResponse>> links,

  /// Long description of the product system.
  required final pulumi.Input<String> longDescription,

  /// Short description of the product system.
  required final pulumi.Input<String> shortDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'descriptionType': descriptionType,
      'keywords': keywords,
      'links':
          pulumi.Input.mapInputValue<
            List<LinkResponse>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<LinkResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'longDescription': longDescription,
      'shortDescription': shortDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      descriptionType: pulumi.decodeInput(
        map['descriptionType'],
        pulumi.decodeString,
      ),
      keywords: pulumi.decodeInput(
        map['keywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      links: pulumi.decodeInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, LinkResponse.fromMap),
      ),
      longDescription: pulumi.decodeInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      shortDescription: pulumi.decodeInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
