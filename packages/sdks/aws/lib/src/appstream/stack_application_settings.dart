// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackApplicationSettings({
  /// Whether application settings should be persisted.
  required final pulumi.Input<bool> enabled,

  /// Name of the settings group. Required when `enabled` is `true`. Can be up to 100 characters.
  final pulumi.Input<String?>? settingsGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'settingsGroup': ?settingsGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      settingsGroup: pulumi.decodeOptionalInput(
        map['settingsGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
