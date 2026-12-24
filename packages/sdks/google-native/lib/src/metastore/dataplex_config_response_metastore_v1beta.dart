// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how metastore metadata should be integrated with the Dataplex service.
class const DataplexConfigResponseMetastoreV1beta({
  /// A reference to the Lake resources that this metastore service is attached to. The key is the lake resource name. Example: projects/{project_number}/locations/{location_id}/lakes/{lake_id}.
  required final pulumi.Input<Map<String, String>> lakeResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lakeResources': lakeResources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lakeResources: pulumi.decodeInput(
        map['lakeResources'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
