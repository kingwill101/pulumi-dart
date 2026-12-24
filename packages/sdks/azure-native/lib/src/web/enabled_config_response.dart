// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabled configuration.
class const EnabledConfigResponse({
  /// True if configuration is enabled, false if it is disabled and null if configuration is not set.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
