// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemoteConfigRemoteConfigParameterGroupParameterDefaultValue({
  /// If true, the parameter is omitted from the parameter values returned
  /// to a client.
  final pulumi.Input<bool?>? useInAppDefault,

  /// The string value that the parameter is set to.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'useInAppDefault': ?useInAppDefault,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useInAppDefault: pulumi.decodeOptionalInput(
        map['useInAppDefault'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
