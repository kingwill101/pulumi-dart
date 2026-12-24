// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Cross Subscription Restore Settings
class const CrossSubscriptionRestoreSettings({
  final pulumi.Input<dynamic>? crossSubscriptionRestoreState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossSubscriptionRestoreState': ?crossSubscriptionRestoreState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossSubscriptionRestoreState: pulumi.decodeOptionalInput(
        map['crossSubscriptionRestoreState'],
        (value) => value,
      ),
    );
  }
}
