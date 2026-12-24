// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AddonsConfigAddonsConfigConnectorsPlatformConfig({
  /// Flag that specifies whether the Connectors Platform add-on is enabled.
  final pulumi.Input<bool?>? enabled,

  /// (Output)
  /// Time at which the Connectors Platform add-on expires in milliseconds since epoch. If unspecified, the add-on will never expire.
  final pulumi.Input<String?>? expiresAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'expiresAt': ?expiresAt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
    );
  }
}
