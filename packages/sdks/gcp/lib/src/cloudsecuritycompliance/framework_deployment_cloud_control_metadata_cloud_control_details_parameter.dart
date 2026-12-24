// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata_cloud_control_details_parameter_parameter_value.dart';

class const FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameter({
  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// Possible parameter value types.
  /// Structure is documented below.
  required final pulumi.Input<
    FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValue
  >
  parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameterValue':
          pulumi.Input.mapInputValue<
            FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValue,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterValue: pulumi.decodeObjectInput(
        map['parameterValue'],
        FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValue
            .fromMap,
      ),
    );
  }
}
