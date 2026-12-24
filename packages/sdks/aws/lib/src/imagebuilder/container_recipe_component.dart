// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_recipe_component_parameter.dart';

class const ContainerRecipeComponent({
  /// ARN of the Image Builder Component to associate.
  required final pulumi.Input<String> componentArn,

  /// Configuration block(s) for parameters to configure the component. Detailed below.
  final pulumi.Input<List<ContainerRecipeComponentParameter>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentArn': componentArn,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerRecipeComponentParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerRecipeComponentParameter,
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerRecipeComponentParameter.fromMap,
        ),
      ),
    );
  }
}
