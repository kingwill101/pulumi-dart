// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_recipes_filter.dart';

/// {@template pulumi_imagebuilder_get_image_recipes_get_image_recipes_args_doc}
/// Arguments for getImageRecipes.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_get_image_recipes_get_image_recipes_args_doc}
class const GetImageRecipesArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetImageRecipesFilter>?>? filters,

  /// Owner of the image recipes. Valid values are `Self`, `Shared`, `Amazon` and `ThirdParty`. Defaults to `Self`.
  final pulumi.Input<String?>? owner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetImageRecipesFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageRecipesFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owner': ?owner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetImageRecipesFilter.fromMap),
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
