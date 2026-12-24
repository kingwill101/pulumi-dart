// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingestion Storage Account Info
class const IngestionStorage({
  /// Gets or sets the public network access setting
  final pulumi.Input<dynamic>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicNetworkAccess': ?publicNetworkAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
    );
  }
}
