// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespaceTopicEventSubscriptionFullUrl.
class const GetNamespaceTopicEventSubscriptionFullUrlResult({
  /// The URL that represents the endpoint of the destination of an event subscription.
  final String? endpointUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpointUrl': ?endpointUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointUrl: pulumi.decodeOptional(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
