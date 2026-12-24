// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionTenantConfigParameterDefinitionDefinitionStringSchema({
  /// Comment describing the parameter.
  final pulumi.Input<String?>? comment,

  /// Default value for the parameter.
  final pulumi.Input<String?>? defaultValue,

  /// Whether the parameter is required.
  required final pulumi.Input<bool> required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'defaultValue': ?defaultValue,
      'required': required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
    );
  }
}
