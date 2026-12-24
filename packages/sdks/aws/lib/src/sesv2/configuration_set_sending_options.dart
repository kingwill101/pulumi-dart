// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetSendingOptions({
  /// If `true`, email sending is enabled for the configuration set. If `false`, email sending is disabled for the configuration set.
  final pulumi.Input<bool?>? sendingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sendingEnabled': ?sendingEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sendingEnabled: pulumi.decodeOptionalInput(
        map['sendingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
