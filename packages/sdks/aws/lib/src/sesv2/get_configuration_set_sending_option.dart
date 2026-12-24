// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetSendingOption({
  /// Whether email sending is enabled.
  required final pulumi.Input<bool> sendingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sendingEnabled': sendingEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sendingEnabled: pulumi.decodeInput(
        map['sendingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
