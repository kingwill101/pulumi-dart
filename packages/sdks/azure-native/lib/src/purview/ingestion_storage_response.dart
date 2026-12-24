// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingestion Storage Account Info
class const IngestionStorageResponse({
  /// Gets or sets the Id.
  required final pulumi.Input<String> id,

  /// Gets or sets the primary endpoint.
  required final pulumi.Input<String> primaryEndpoint,

  /// Gets or sets the public network access setting
  final pulumi.Input<String?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'primaryEndpoint': primaryEndpoint,
      'publicNetworkAccess': ?publicNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      primaryEndpoint: pulumi.decodeInput(
        map['primaryEndpoint'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
