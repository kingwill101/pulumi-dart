// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemoteConfigRemoteConfigParameterGroupParameterConditionalValue({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> conditionName,

  /// If true, the parameter is omitted from the parameter values returned
  /// to a client.
  final pulumi.Input<bool?>? useInAppDefault,

  /// The string value that the parameter is set to.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionName': conditionName,
      'useInAppDefault': ?useInAppDefault,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionName: pulumi.decodeInput(
        map['conditionName'],
        pulumi.decodeString,
      ),
      useInAppDefault: pulumi.decodeOptionalInput(
        map['useInAppDefault'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
