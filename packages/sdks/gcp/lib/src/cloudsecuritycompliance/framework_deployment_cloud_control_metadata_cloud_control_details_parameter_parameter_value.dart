// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata_cloud_control_details_parameter_parameter_value_oneof_value.dart';
import 'framework_deployment_cloud_control_metadata_cloud_control_details_parameter_parameter_value_string_list_value.dart';

class const FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValue({
  /// Represents a boolean value.
  final pulumi.Input<bool?>? boolValue,

  /// Represents a double value.
  final pulumi.Input<double?>? numberValue,

  /// Sub-parameter values.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValue?
  >?
  oneofValue,

  /// A list of strings.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueStringListValue?
  >?
  stringListValue,

  /// Represents a string value.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': ?boolValue,
      'numberValue': ?numberValue,
      'oneofValue':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValue,
            Map<String, dynamic>
          >(oneofValue, (value) => value.toMap()),
      'stringListValue':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueStringListValue,
            Map<String, dynamic>
          >(stringListValue, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeOptionalInput(
        map['boolValue'],
        pulumi.decodeBool,
      ),
      numberValue: pulumi.decodeOptionalInput(
        map['numberValue'],
        pulumi.decodeNumber,
      ),
      oneofValue: pulumi.decodeOptionalObjectInput(
        map['oneofValue'],
        FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueOneofValue
            .fromMap,
      ),
      stringListValue: pulumi.decodeOptionalObjectInput(
        map['stringListValue'],
        FrameworkDeploymentCloudControlMetadataCloudControlDetailsParameterParameterValueStringListValue
            .fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
