// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockFoundationModelConfigurationParsingPrompt({
  /// Instructions for interpreting the contents of the document.
  required final pulumi.Input<String> parsingPromptString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parsingPromptString': parsingPromptString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parsingPromptString: pulumi.decodeInput(
        map['parsingPromptString'],
        pulumi.decodeString,
      ),
    );
  }
}
