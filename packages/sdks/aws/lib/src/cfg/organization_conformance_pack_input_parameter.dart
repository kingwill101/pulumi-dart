// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationConformancePackInputParameter({
  /// The input key.
  required final pulumi.Input<String> parameterName,

  /// The input value.
  required final pulumi.Input<String> parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterName': parameterName,
      'parameterValue': parameterValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
      parameterValue: pulumi.decodeInput(
        map['parameterValue'],
        pulumi.decodeString,
      ),
    );
  }
}
