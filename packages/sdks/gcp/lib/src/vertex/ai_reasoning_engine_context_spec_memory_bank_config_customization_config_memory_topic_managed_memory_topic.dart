// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigMemoryTopicManagedMemoryTopic({
  /// Managed topic enum (e.g. USER_PREFERENCES, EXPLICIT_INSTRUCTIONS).
  final pulumi.Input<String?>? managedTopicEnum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedTopicEnum': ?managedTopicEnum};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedTopicEnum: pulumi.decodeOptionalInput(
        map['managedTopicEnum'],
        pulumi.decodeString,
      ),
    );
  }
}
