// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_resource_selection_recipe.dart';

class const LifecyclePolicyResourceSelection({
  /// A list of recipe that are used as selection criteria for the output images that the lifecycle policy applies to. Detailed below.
  final pulumi.Input<List<LifecyclePolicyResourceSelectionRecipe>?>? recipes,

  /// A list of tags that are used as selection criteria for the Image Builder image resources that the lifecycle policy applies to.
  final pulumi.Input<Map<String, String>?>? tagMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recipes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LifecyclePolicyResourceSelectionRecipe>,
            List<Map<String, dynamic>>
          >(
            recipes,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyResourceSelectionRecipe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tagMap': ?tagMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recipes: pulumi.decodeOptionalInput(
        map['recipes'],
        (value) => pulumi.decodeObjectList(
          value,
          LifecyclePolicyResourceSelectionRecipe.fromMap,
        ),
      ),
      tagMap: pulumi.decodeOptionalInput(
        map['tagMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
