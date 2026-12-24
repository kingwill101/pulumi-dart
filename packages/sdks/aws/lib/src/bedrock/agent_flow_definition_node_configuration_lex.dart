// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentFlowDefinitionNodeConfigurationLex({
  /// ARN of the Amazon Lex bot alias to invoke.
  required final pulumi.Input<String> botAliasArn,

  /// Locale to use when invoking the Amazon Lex bot, such as `en_US`.
  required final pulumi.Input<String> localeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'botAliasArn': botAliasArn, 'localeId': localeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botAliasArn: pulumi.decodeInput(map['botAliasArn'], pulumi.decodeString),
      localeId: pulumi.decodeInput(map['localeId'], pulumi.decodeString),
    );
  }
}
