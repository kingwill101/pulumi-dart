// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_cloud_control_detail_parameter_parameter_value.dart';

class const FrameworkCloudControlDetailParameter({
  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// Possible parameter value types.
  /// Structure is documented below.
  required final pulumi.Input<
    FrameworkCloudControlDetailParameterParameterValue
  >
  parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameterValue':
          pulumi.Input.mapInputValue<
            FrameworkCloudControlDetailParameterParameterValue,
            Map<String, dynamic>
          >(parameterValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterValue: pulumi.decodeObjectInput(
        map['parameterValue'],
        FrameworkCloudControlDetailParameterParameterValue.fromMap,
      ),
    );
  }
}
