// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigNoWrapper({
  /// When true, writes the Pub/Sub message metadata to `x-goog-pubsub-&lt;KEY&gt;:&lt;VAL&gt;` headers of the
  /// HTTP request. Writes the Pub/Sub message attributes to `&lt;KEY&gt;:&lt;VAL&gt;` headers of the HTTP request.
  final pulumi.Input<bool?>? writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'writeMetadata': ?writeMetadata};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      writeMetadata: pulumi.decodeOptionalInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
