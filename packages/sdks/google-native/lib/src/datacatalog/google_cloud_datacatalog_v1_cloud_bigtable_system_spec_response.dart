// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification that applies to all entries that are part of `CLOUD_BIGTABLE` system (user_specified_type)
class const GoogleCloudDatacatalogV1CloudBigtableSystemSpecResponse({
  /// Display name of the Instance. This is user specified and different from the resource name.
  required final pulumi.Input<String> instanceDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceDisplayName': instanceDisplayName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceDisplayName: pulumi.decodeInput(
        map['instanceDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
