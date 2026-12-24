// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWebAppSyncFunctionTriggersSlot.
class const ListWebAppSyncFunctionTriggersSlotResult({
  /// Secret key.
  final String? key,

  /// Trigger URL.
  final String? triggerUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'triggerUrl': ?triggerUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      triggerUrl: pulumi.decodeOptional(map['triggerUrl'], pulumi.decodeString),
    );
  }
}
