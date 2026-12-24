// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigMetastoreConfig({
  /// Required. Resource name of an existing Dataproc Metastore service. Example: * `projects/`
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
