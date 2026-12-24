// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Offline configuration
class const SqlDbOfflineConfigurationResponse({
  /// Offline migration
  required final pulumi.Input<bool> offline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offline': offline};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(offline: pulumi.decodeInput(map['offline'], pulumi.decodeBool));
  }
}
