// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the named partition scheme of the service.
class const NamedPartitionSchemeResponse({
  /// Array for the names of the partitions.
  required final pulumi.Input<List<String>> names,

  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'Named'.
  required final pulumi.Input<String> partitionScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'names': names,
      'partitionScheme': partitionScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      partitionScheme: pulumi.decodeInput(
        map['partitionScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
