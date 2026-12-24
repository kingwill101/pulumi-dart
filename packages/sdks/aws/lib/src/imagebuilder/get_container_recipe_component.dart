// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_container_recipe_component_parameter.dart';

class const GetContainerRecipeComponent({
  /// ARN of the Image Builder Component.
  required final pulumi.Input<String> componentArn,

  /// Set of parameters that are used to configure the component.
  required final pulumi.Input<List<GetContainerRecipeComponentParameter>>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentArn': componentArn,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GetContainerRecipeComponentParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetContainerRecipeComponentParameter,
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
          GetContainerRecipeComponentParameter.fromMap,
        ),
      ),
    );
  }
}
