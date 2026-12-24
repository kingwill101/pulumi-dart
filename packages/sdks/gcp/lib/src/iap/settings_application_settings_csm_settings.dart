// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsApplicationSettingsCsmSettings({
  /// Audience claim set in the generated RCToken. This value is not validated by IAP.
  final pulumi.Input<String?>? rctokenAud,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rctokenAud': ?rctokenAud};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rctokenAud: pulumi.decodeOptionalInput(
        map['rctokenAud'],
        pulumi.decodeString,
      ),
    );
  }
}
