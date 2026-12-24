// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Origin of a process.
class const GoogleCloudDatacatalogLineageV1OriginResponse({
  /// If the source_type isn't CUSTOM, the value of this field should be a GCP resource name of the system, which reports lineage. The project and location parts of the resource name must match the project and location of the lineage resource being created. Examples: - `{source_type: COMPOSER, name: "projects/foo/locations/us/environments/bar"}` - `{source_type: BIGQUERY, name: "projects/foo/locations/eu"}` - `{source_type: CUSTOM, name: "myCustomIntegration"}`
  required final pulumi.Input<String> name,

  /// Type of the source. Use of a source_type other than `CUSTOM` for process creation or updating is highly discouraged, and may be restricted in the future without notice.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'sourceType': sourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
