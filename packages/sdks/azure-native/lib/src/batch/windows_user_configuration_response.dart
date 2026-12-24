// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties used to create a user account on a Windows node.
class const WindowsUserConfigurationResponse({
  /// Specifies login mode for the user. The default value is Interactive.
  final pulumi.Input<String?>? loginMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loginMode': ?loginMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginMode: pulumi.decodeOptionalInput(
        map['loginMode'],
        pulumi.decodeString,
      ),
    );
  }
}
