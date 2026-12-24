// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionConfigurationAsset({
  /// The name of the database.
  final pulumi.Input<String?>? database,

  /// The full resource name of the Google Cloud resource.
  /// For AlloyDB, this is in the format of
  /// `//alloydb.googleapis.com/projects/{project}/locations/{region}/clusters/{cluster}/instances/{instance}`.
  final pulumi.Input<String?>? googleCloudResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'googleCloudResource': ?googleCloudResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      googleCloudResource: pulumi.decodeOptionalInput(
        map['googleCloudResource'],
        pulumi.decodeString,
      ),
    );
  }
}
