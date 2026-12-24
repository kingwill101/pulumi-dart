// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAccountKeys.
class const ListAccountKeysResult({
  /// Gets or sets the primary connection string.
  final String? atlasKafkaPrimaryEndpoint,

  /// Gets or sets the secondary connection string.
  final String? atlasKafkaSecondaryEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atlasKafkaPrimaryEndpoint': ?atlasKafkaPrimaryEndpoint,
      'atlasKafkaSecondaryEndpoint': ?atlasKafkaSecondaryEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atlasKafkaPrimaryEndpoint: pulumi.decodeOptional(
        map['atlasKafkaPrimaryEndpoint'],
        pulumi.decodeString,
      ),
      atlasKafkaSecondaryEndpoint: pulumi.decodeOptional(
        map['atlasKafkaSecondaryEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
