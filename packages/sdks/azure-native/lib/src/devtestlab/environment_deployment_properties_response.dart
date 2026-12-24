// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_template_parameter_properties_response.dart';

/// Properties of an environment deployment.
class const EnvironmentDeploymentPropertiesResponse({
  /// The Azure Resource Manager template's identifier.
  final pulumi.Input<String?>? armTemplateId,

  /// The parameters of the Azure Resource Manager template.
  final pulumi.Input<List<ArmTemplateParameterPropertiesResponse>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armTemplateId': ?armTemplateId,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArmTemplateParameterPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ArmTemplateParameterPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armTemplateId: pulumi.decodeOptionalInput(
        map['armTemplateId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ArmTemplateParameterPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
