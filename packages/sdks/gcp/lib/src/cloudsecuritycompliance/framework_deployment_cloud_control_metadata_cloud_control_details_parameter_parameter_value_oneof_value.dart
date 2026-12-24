// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata_cloud_control_details_parameter_parameter_value_oneof_value_parameter_value.dart';

class const FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValue({
  /// The name of the parameter.
  final pulumi.Input<String?>? name,

  /// The value of the parameter.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValueParameterValue?
  >?
  parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parameterValue':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValueParameterValue,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterValue: pulumi.decodeOptionalObjectInput(
        map['parameterValue'],
        FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValueParameterValue
            .fromMap,
      ),
    );
  }
}
