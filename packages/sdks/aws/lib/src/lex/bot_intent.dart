// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BotIntent({
  /// The name of the intent. Must be less than or equal to 100 characters in length.
  required final pulumi.Input<String> intentName,

  /// The version of the intent. Must be less than or equal to 64 characters in length.
  required final pulumi.Input<String> intentVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intentName': intentName,
      'intentVersion': intentVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intentName: pulumi.decodeInput(map['intentName'], pulumi.decodeString),
      intentVersion: pulumi.decodeInput(
        map['intentVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
