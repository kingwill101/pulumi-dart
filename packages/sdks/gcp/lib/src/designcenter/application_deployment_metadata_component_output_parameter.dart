// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_deployment_metadata_component_output_parameter_parameter.dart';

class const ApplicationDeploymentMetadataComponentOutputParameter({
  /// (Output)
  /// The name of the component that the output parameters belong to.
  final pulumi.Input<String?>? component,

  /// (Output)
  /// The output parameters of the component.
  /// Structure is documented below.
  final pulumi.Input<
    List<ApplicationDeploymentMetadataComponentOutputParameterParameter>?
  >?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': ?component,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationDeploymentMetadataComponentOutputParameterParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDeploymentMetadataComponentOutputParameterParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeOptionalInput(
        map['component'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDeploymentMetadataComponentOutputParameterParameter
              .fromMap,
        ),
      ),
    );
  }
}
