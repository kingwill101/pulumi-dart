// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentActionGroupFunctionSchemaMemberFunctionsFunctionParameter({
  /// Description of the parameter. Helps the foundation model determine how to elicit the parameters from the user.
  final pulumi.Input<String?>? description,

  /// Name of the parameter.
  ///
  /// **Note:** The argument name `mapBlockKey` may seem out of context, but is necessary for backward compatibility reasons in the provider.
  required final pulumi.Input<String> mapBlockKey,

  /// Whether to require the parameter for the agent to complete the function for action group invocation.
  final pulumi.Input<bool?>? required,

  /// Data type of the parameter. Valid values: `string`, `number`, `integer`, `boolean`, `array`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'mapBlockKey': mapBlockKey,
      'required': ?required,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
