// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_recipe_component_parameter.dart';

class const GetImageRecipeComponent({
  /// ARN of the Image Builder Component.
  required final pulumi.Input<String> componentArn,

  /// Set of parameters that are used to configure the component.
  required final pulumi.Input<List<GetImageRecipeComponentParameter>>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentArn': componentArn,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GetImageRecipeComponentParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageRecipeComponentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentArn: pulumi.decodeInput(
        map['componentArn'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageRecipeComponentParameter.fromMap,
        ),
      ),
    );
  }
}
