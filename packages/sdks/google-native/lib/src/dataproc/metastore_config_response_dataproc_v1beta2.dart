// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a Metastore configuration.
class const MetastoreConfigResponseDataprocV1beta2({
  /// Resource name of an existing Dataproc Metastore service.Example: projects/[project_id]/locations/[dataproc_region]/services/[service-name]
  required final pulumi.Input<String> dataprocMetastoreService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataprocMetastoreService': dataprocMetastoreService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataprocMetastoreService: pulumi.decodeInput(
        map['dataprocMetastoreService'],
        pulumi.decodeString,
      ),
    );
  }
}
