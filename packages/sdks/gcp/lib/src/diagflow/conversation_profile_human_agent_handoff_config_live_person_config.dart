// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileHumanAgentHandoffConfigLivePersonConfig({
  /// Account number of the LivePerson account to connect.
  required final pulumi.Input<String> accountNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountNumber': accountNumber};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountNumber: pulumi.decodeInput(
        map['accountNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
