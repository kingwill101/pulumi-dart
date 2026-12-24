// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_response.dart';

/// Category related properties of a child configuration.
class const CategoryInformationResponse({
  /// Category display name of the child configuration.
  final pulumi.Input<String?>? categoryDisplayName,

  /// Category name of the child configuration.
  final pulumi.Input<String?>? categoryName,

  /// Description text for the category.
  final pulumi.Input<String?>? description,

  /// Links for the category.
  final pulumi.Input<List<LinkResponse>?>? links,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoryDisplayName': ?categoryDisplayName,
      'categoryName': ?categoryName,
      'description': ?description,
      'links':
          ?pulumi.Input.mapOptionalInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoryDisplayName: pulumi.decodeOptionalInput(
        map['categoryDisplayName'],
        pulumi.decodeString,
      ),
      categoryName: pulumi.decodeOptionalInput(
        map['categoryName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, LinkResponse.fromMap),
      ),
    );
  }
}
