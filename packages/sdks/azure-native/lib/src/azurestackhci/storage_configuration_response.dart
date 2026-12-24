// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage configuration.
class const StorageConfigurationResponse({
  /// Partition size.
  final pulumi.Input<String?>? partitionSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionSize': ?partitionSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionSize: pulumi.decodeOptionalInput(
        map['partitionSize'],
        pulumi.decodeString,
      ),
    );
  }
}
