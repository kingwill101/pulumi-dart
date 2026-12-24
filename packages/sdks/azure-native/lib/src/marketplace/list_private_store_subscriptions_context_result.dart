// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listPrivateStoreSubscriptionsContext.
class const ListPrivateStoreSubscriptionsContextResult({
  final List<String>? subscriptionsIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subscriptionsIds': ?subscriptionsIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptionsIds: pulumi.decodeOptional(
        map['subscriptionsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
