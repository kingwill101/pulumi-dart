// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the `data` field as the HTTP body for delivery.
class const NoWrapperResponse({
  /// Optional. When true, writes the Pub/Sub message metadata to `x-goog-pubsub-:` headers of the HTTP request. Writes the Pub/Sub message attributes to `:` headers of the HTTP request.
  required final pulumi.Input<bool> writeMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'writeMetadata': writeMetadata};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      writeMetadata: pulumi.decodeInput(
        map['writeMetadata'],
        pulumi.decodeBool,
      ),
    );
  }
}
