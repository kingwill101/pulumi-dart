// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Parameter
class const ParameterRedshiftClusterParameterGroupResponse({
  /// The name of the parameter.
  final pulumi.Input<String?>? parameterName,

  /// The value of the parameter. If `ParameterName` is `wlm_json_configuration`, then the maximum size of `ParameterValue` is 8000 characters.
  final pulumi.Input<String?>? parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterName': ?parameterName,
      'parameterValue': ?parameterValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterName: pulumi.decodeOptionalInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
      parameterValue: pulumi.decodeOptionalInput(
        map['parameterValue'],
        pulumi.decodeString,
      ),
    );
  }
}
