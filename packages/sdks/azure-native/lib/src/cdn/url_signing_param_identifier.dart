// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how to identify a parameter for a specific purpose e.g. expires
class const UrlSigningParamIdentifier({
  /// Indicates the purpose of the parameter
  required final pulumi.Input<dynamic> paramIndicator,

  /// Parameter name
  required final pulumi.Input<String> paramName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paramIndicator': paramIndicator,
      'paramName': paramName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paramIndicator: pulumi.decodeInput(
        map['paramIndicator'],
        (value) => value,
      ),
      paramName: pulumi.decodeInput(map['paramName'], pulumi.decodeString),
    );
  }
}
