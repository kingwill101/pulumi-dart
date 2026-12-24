// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Windows operating system settings to apply to the virtual machine.
class const WindowsConfigurationResponse({
  /// If omitted, the default value is true.
  final pulumi.Input<bool?>? enableAutomaticUpdates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableAutomaticUpdates': ?enableAutomaticUpdates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAutomaticUpdates: pulumi.decodeOptionalInput(
        map['enableAutomaticUpdates'],
        pulumi.decodeBool,
      ),
    );
  }
}
