// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic Configuration Properties
class const DynamicConfigurationProperties({
  /// Current Version of dynamic configuration
  required final pulumi.Input<String> currentVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'currentVersion': currentVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersion: pulumi.decodeInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
