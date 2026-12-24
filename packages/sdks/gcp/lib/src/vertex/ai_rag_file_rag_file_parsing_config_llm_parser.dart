// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileRagFileParsingConfigLlmParser({
  /// The prompt to use for parsing. If not specified, a default prompt is used.
  final pulumi.Input<String?>? customParsingPrompt,

  /// The maximum number of requests the job is allowed to make to the LLM
  /// model per minute.
  final pulumi.Input<int?>? maxParsingRequestsPerMin,

  /// The name of a LLM model used for parsing. Format:
  /// `projects/{project_id}/locations/{location}/publishers/{publisher}/models/{model}`.
  final pulumi.Input<String?>? modelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customParsingPrompt': ?customParsingPrompt,
      'maxParsingRequestsPerMin': ?maxParsingRequestsPerMin,
      'modelName': ?modelName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customParsingPrompt: pulumi.decodeOptionalInput(
        map['customParsingPrompt'],
        pulumi.decodeString,
      ),
      maxParsingRequestsPerMin: pulumi.decodeOptionalInput(
        map['maxParsingRequestsPerMin'],
        pulumi.decodeInt,
      ),
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
        pulumi.decodeString,
      ),
    );
  }
}
