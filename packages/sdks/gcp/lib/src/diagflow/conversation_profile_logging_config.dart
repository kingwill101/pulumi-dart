// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileLoggingConfig({
  /// Whether to log conversation events
  final pulumi.Input<bool?>? enableStackdriverLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableStackdriverLogging': ?enableStackdriverLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableStackdriverLogging: pulumi.decodeOptionalInput(
        map['enableStackdriverLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
