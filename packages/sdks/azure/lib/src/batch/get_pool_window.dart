// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolWindow({
  /// Whether automatic updates are enabled on the virtual machine.
  required final pulumi.Input<bool> enableAutomaticUpdates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableAutomaticUpdates': enableAutomaticUpdates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAutomaticUpdates: pulumi.decodeInput(
        map['enableAutomaticUpdates'],
        pulumi.decodeBool,
      ),
    );
  }
}
