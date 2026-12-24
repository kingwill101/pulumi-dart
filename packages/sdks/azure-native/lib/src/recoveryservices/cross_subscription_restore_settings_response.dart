// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Cross Subscription Restore Settings
class const CrossSubscriptionRestoreSettingsResponse({
  final pulumi.Input<String?>? crossSubscriptionRestoreState,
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
        pulumi.decodeString,
      ),
    );
  }
}
