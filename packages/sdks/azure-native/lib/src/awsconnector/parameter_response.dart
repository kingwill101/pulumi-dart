// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Parameter
class const ParameterResponse({
  /// The key associated with the parameter. If you don't specify a key and value for a particular parameter, AWS CloudFormation uses the default value that is specified in your template.
  final pulumi.Input<String?>? parameterKey,

  /// The input value associated with the parameter.
  final pulumi.Input<String?>? parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterKey': ?parameterKey,
      'parameterValue': ?parameterValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterKey: pulumi.decodeOptionalInput(
        map['parameterKey'],
        pulumi.decodeString,
      ),
      parameterValue: pulumi.decodeOptionalInput(
        map['parameterValue'],
        pulumi.decodeString,
      ),
    );
  }
}
