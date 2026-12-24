// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryAutoDetectionConfiguration({
  /// Whether auto-detection is requested for the registry.
  required final pulumi.Input<bool> enabled,

  /// Source from which resources are detected. Valid values: `ORGANIZATION`.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
