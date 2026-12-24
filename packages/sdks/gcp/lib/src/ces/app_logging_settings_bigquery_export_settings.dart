// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppLoggingSettingsBigqueryExportSettings({
  /// The BigQuery dataset to export the data to.
  final pulumi.Input<String?>? dataset,

  /// Indicates whether the BigQuery export is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The project ID of the BigQuery dataset to export the data to.
  /// Note: If the BigQuery dataset is in a different project from the app, you should grant
  /// roles/bigquery.admin role to the CES service agent service-&lt;PROJECT-
  /// NUMBER&gt;@gcp-sa-ces.iam.gserviceaccount.com.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': ?dataset,
      'enabled': ?enabled,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
