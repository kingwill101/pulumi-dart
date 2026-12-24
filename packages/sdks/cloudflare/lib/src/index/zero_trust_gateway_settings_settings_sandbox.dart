// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewaySettingsSettingsSandbox({
  /// Specify whether to enable the sandbox.
  final pulumi.Input<bool?>? enabled,

  /// Specify the action to take when the system cannot scan the file.
  /// Available values: "allow", "block".
  final pulumi.Input<String?>? fallbackAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'fallbackAction': ?fallbackAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fallbackAction: pulumi.decodeOptionalInput(
        map['fallbackAction'],
        pulumi.decodeString,
      ),
    );
  }
}
