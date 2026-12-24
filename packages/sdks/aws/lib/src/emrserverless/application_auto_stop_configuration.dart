// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAutoStopConfiguration({
  /// Enables the application to automatically stop after a certain amount of time being idle. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The amount of idle time in minutes after which your application will automatically stop. Defaults to `15` minutes.
  final pulumi.Input<int?>? idleTimeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'idleTimeoutMinutes': ?idleTimeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idleTimeoutMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
