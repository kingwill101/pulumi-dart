// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataDiscoverySpecBigqueryPublishingConfig({
  /// The BigQuery connection used to create BigLake tables. Must be in the form `projects/{projectId}/locations/{locationId}/connections/{connection_id}`.
  final pulumi.Input<String?>? connection,

  /// The location of the BigQuery dataset to publish BigLake external or non-BigLake external tables to.
  final pulumi.Input<String?>? location,

  /// The project of the BigQuery dataset to publish BigLake external or non-BigLake external tables to. If not specified, the project of the Cloud Storage bucket will be used. The format is "projects/{project_id_or_number}".
  final pulumi.Input<String?>? project,

  /// Determines whether to publish discovered tables as BigLake external tables or non-BigLake external tables.
  /// Possible values are: `TABLE_TYPE_UNSPECIFIED`, `EXTERNAL`, `BIGLAKE`.
  final pulumi.Input<String?>? tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection': ?connection,
      'location': ?location,
      'project': ?project,
      'tableType': ?tableType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalInput(
        map['connection'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableType: pulumi.decodeOptionalInput(
        map['tableType'],
        pulumi.decodeString,
      ),
    );
  }
}
