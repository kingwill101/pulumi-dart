// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Parameter
class const Parameter({
  /// The key associated with the parameter. If you don't specify a key and value for a particular parameter, AWS CloudFormation uses the default value that is specified in your template.
  final pulumi.Input<String?>? parameterKey,

  /// The name of the parameter.
  final pulumi.Input<String?>? parameterName,

  /// The value of the parameter. If `ParameterName` is `wlm_json_configuration`, then the maximum size of `ParameterValue` is 8000 characters.
  final pulumi.Input<String?>? parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterKey': ?parameterKey,
      'parameterName': ?parameterName,
      'parameterValue': ?parameterValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterKey: pulumi.decodeOptionalInput(
        map['parameterKey'],
        pulumi.decodeString,
      ),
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
