// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppErrorHandlingSettingFallbackResponseConfig({
  /// (Output)
  /// The fallback messages in case of system errors (e.g. LLM errors),
  /// mapped by supported language code
  /// (https://docs.cloud.google.com/customer-engagement-ai/conversational-agents/ps/reference/language).
  final pulumi.Input<Map<String, String>?>? customFallbackMessages,

  /// (Output)
  /// The maximum number of fallback attempts to make before the agent
  /// emitting EndSession Signal.
  final pulumi.Input<int?>? maxFallbackAttempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFallbackMessages': ?customFallbackMessages,
      'maxFallbackAttempts': ?maxFallbackAttempts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFallbackMessages: pulumi.decodeOptionalInput(
        map['customFallbackMessages'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxFallbackAttempts: pulumi.decodeOptionalInput(
        map['maxFallbackAttempts'],
        pulumi.decodeInt,
      ),
    );
  }
}
