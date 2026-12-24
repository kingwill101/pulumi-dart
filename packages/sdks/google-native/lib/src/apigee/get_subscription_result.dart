// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// Name of the API product for which the developer is purchasing a subscription.
  final String? apiproduct,

  /// Time when the API product subscription was created in milliseconds since epoch.
  final String? createdAt,

  /// Time when the API product subscription ends in milliseconds since epoch.
  final String? endTime,

  /// Time when the API product subscription was last modified in milliseconds since epoch.
  final String? lastModifiedAt,

  /// Name of the API product subscription.
  final String? name,

  /// Time when the API product subscription starts in milliseconds since epoch.
  final String? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiproduct': ?apiproduct,
      'createdAt': ?createdAt,
      'endTime': ?endTime,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeOptional(map['apiproduct'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
    );
  }
}
