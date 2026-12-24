// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listEASubscriptionListMigrationDatePost.
class const ListEASubscriptionListMigrationDatePostResult({
  /// Is subscription in the grand fatherable subscription list.
  final bool? isGrandFatherableSubscription,

  /// Time to start using new pricing model.
  final String? optedInDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isGrandFatherableSubscription': ?isGrandFatherableSubscription,
      'optedInDate': ?optedInDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isGrandFatherableSubscription: pulumi.decodeOptional(
        map['isGrandFatherableSubscription'],
        pulumi.decodeBool,
      ),
      optedInDate: pulumi.decodeOptional(
        map['optedInDate'],
        pulumi.decodeString,
      ),
    );
  }
}
