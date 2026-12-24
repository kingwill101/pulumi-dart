// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfigModelSetting({
  /// (Output)
  /// The LLM model that the agent should use.
  /// If not set, the agent will inherit the model from its parent agent.
  final pulumi.Input<String?>? model,

  /// (Output)
  /// If set, this temperature will be used for the LLM model. Temperature
  /// controls the randomness of the model's responses. Lower temperatures
  /// produce responses that are more predictable. Higher temperatures produce
  /// responses that are more creative.
  final pulumi.Input<double?>? temperature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'model': ?model, 'temperature': ?temperature};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
    );
  }
}
