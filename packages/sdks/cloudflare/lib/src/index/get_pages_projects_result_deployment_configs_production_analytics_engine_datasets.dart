// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionAnalyticsEngineDatasets({
  /// Name of the dataset.
  required final pulumi.Input<String> dataset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataset': dataset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
    );
  }
}
