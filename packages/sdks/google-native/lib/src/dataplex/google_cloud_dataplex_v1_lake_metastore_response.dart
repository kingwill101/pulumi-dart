// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings to manage association of Dataproc Metastore with a lake.
class const GoogleCloudDataplexV1LakeMetastoreResponse({
  /// Optional. A relative reference to the Dataproc Metastore (https://cloud.google.com/dataproc-metastore/docs) service associated with the lake: projects/{project_id}/locations/{location_id}/services/{service_id}
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
