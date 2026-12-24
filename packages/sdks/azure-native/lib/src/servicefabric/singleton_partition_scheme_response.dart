// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the partition scheme of a singleton-partitioned, or non-partitioned service.
class const SingletonPartitionSchemeResponse({
  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'Singleton'.
  required final pulumi.Input<String> partitionScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionScheme': partitionScheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionScheme: pulumi.decodeInput(
        map['partitionScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
