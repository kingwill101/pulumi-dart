// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Sensitive Data Discovery.
class const SensitiveDataDiscoveryProperties({
  /// Indicates whether Sensitive Data Discovery should be enabled.
  final pulumi.Input<bool?>? isEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isEnabled': ?isEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
