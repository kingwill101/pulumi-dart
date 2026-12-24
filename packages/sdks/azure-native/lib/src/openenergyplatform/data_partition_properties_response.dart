// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the properties of an individual data partition.
class const DataPartitionPropertiesResponse({
  /// Name of the data partition
  final pulumi.Input<String?>? name,

  /// Name of the data partition
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
