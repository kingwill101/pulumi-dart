// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_subscription_synchronization_response.dart';

/// Result data returned by listShareSubscriptionSynchronizations.
class const ListShareSubscriptionSynchronizationsResult({
  /// The Url of next result page.
  final String? nextLink,

  /// Collection of items of type DataTransferObjects.
  final List<ShareSubscriptionSynchronizationResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ShareSubscriptionSynchronizationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ShareSubscriptionSynchronizationResponse.fromMap,
        ),
      ),
    );
  }
}
