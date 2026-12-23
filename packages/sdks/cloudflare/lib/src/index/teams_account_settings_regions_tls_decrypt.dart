// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class TeamsAccountSettingsRegionsTlsDecrypt {
  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [TeamsAccountSettingsRegionsTlsDecrypt].
  /// [enabled] Specify whether to inspect encrypted HTTP traffic.
  const TeamsAccountSettingsRegionsTlsDecrypt({
    this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
    };
  }

  factory TeamsAccountSettingsRegionsTlsDecrypt.fromMap(Map<String, dynamic> map) {
    return TeamsAccountSettingsRegionsTlsDecrypt(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
