// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Storage config of AzureStackHCI Cluster.
class StorageResponse {
  /// By default, this mode is set to Express and your storage is configured as per best practices based on the number of nodes in the cluster. Allowed values are 'Express','InfraOnly', 'KeepStorage'
  final pulumi.Input<String?>? configurationMode;

  /// Creates a new [StorageResponse].
  /// [configurationMode] By default, this mode is set to Express and your storage is configured as per best practices based on the number of nodes in the cluster. Allowed values are 'Express','InfraOnly', 'KeepStorage'
  new({pulumi.Input<String?>? configurationMode})
    : configurationMode =
          configurationMode ?? pulumi.Input.fromValue('Express');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationMode': ?configurationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationMode: pulumi.decodeOptionalInput(
        map['configurationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
