// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CrossSubscriptionRestore Settings
class const CrossSubscriptionRestoreSettings({
  /// CrossSubscriptionRestore state
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
