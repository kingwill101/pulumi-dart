// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_container_recipes_filter.dart';

/// {@template pulumi_imagebuilder_get_container_recipes_get_container_recipes_args_doc}
/// Arguments for getContainerRecipes.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_get_container_recipes_get_container_recipes_args_doc}
class const GetContainerRecipesArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetContainerRecipesFilter>?>? filters,

  /// Owner of the container recipes. Valid values are `Self`, `Shared`, `Amazon` and `ThirdParty`. Defaults to `Self`.
  final pulumi.Input<String?>? owner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetContainerRecipesFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetContainerRecipesFilter,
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
            pulumi.decodeObjectList(value, GetContainerRecipesFilter.fromMap),
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
