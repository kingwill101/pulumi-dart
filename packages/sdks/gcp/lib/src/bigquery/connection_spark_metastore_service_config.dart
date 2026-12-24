// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionSparkMetastoreServiceConfig({
  /// Resource name of an existing Dataproc Metastore service in the form of projects/[projectId]/locations/[region]/services/[serviceId].
  final pulumi.Input<String?>? metastoreService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metastoreService': ?metastoreService};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreService: pulumi.decodeOptionalInput(
        map['metastoreService'],
        pulumi.decodeString,
      ),
    );
  }
}
