// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsAccessSettingsCorsSettings({
  /// Configuration to allow HTTP OPTIONS calls to skip authorization.
  /// If undefined, IAP will not apply any special logic to OPTIONS requests.
  final pulumi.Input<bool?>? allowHttpOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowHttpOptions': ?allowHttpOptions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowHttpOptions: pulumi.decodeOptionalInput(
        map['allowHttpOptions'],
        pulumi.decodeBool,
      ),
    );
  }
}
