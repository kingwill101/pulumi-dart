// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_recipes_filter.dart';

/// Result data returned by getImageRecipes.
class const GetImageRecipesResult({
  /// Set of ARNs of the matched Image Builder Image Recipes.
  final List<String>? arns,
  final List<GetImageRecipesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of names of the matched Image Builder Image Recipes.
  final List<String>? names,
  final String? owner,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageRecipesFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'names': ?names,
      'owner': ?owner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageRecipesFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
