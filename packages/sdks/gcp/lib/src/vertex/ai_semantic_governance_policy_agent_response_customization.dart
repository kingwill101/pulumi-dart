// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSemanticGovernancePolicyAgentResponseCustomization({
  /// Custom message shown to the end user when the policy check results in a denial. Use this
  /// to explain the rationale to the user. Max 1000 characters.
  final pulumi.Input<String?>? denialMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'denialMessage': ?denialMessage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denialMessage: pulumi.decodeOptionalInput(
        map['denialMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
