// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGatewayProvidersProviderConnectionParameter({
  /// The values the parameter accepts, when restricted.
  required final pulumi.Input<List<String>> allowedValues,

  /// The parameter's description.
  required final pulumi.Input<String> description,

  /// The kind of input the parameter takes.
  required final pulumi.Input<String> inputKind,

  /// The parameter's key in `connectionParameters`.
  required final pulumi.Input<String> key,

  /// The parameter's label.
  required final pulumi.Input<String> label,

  /// Whether the parameter is required.
  required final pulumi.Input<bool> required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': allowedValues,
      'description': description,
      'inputKind': inputKind,
      'key': key,
      'label': label,
      'required': required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      inputKind: pulumi.decodeInput(map['inputKind'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
    );
  }
}
