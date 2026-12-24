// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationAutoStartConfiguration({
  /// Enables the application to automatically start on job submission. Defaults to `true`.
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
