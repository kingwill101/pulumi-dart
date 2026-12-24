// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration specific to LivePerson (https://www.liveperson.com).
class const GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigLivePersonConfigResponse({
  /// Account number of the LivePerson account to connect. This is the account number you input at the login page.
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
