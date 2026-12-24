// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudAiplatformV1beta1FeatureViewBigQuerySourceResponse({
  /// Columns to construct entity_id / row keys. Start by supporting 1 only.
  required final pulumi.Input<List<String>> entityIdColumns,

  /// The BigQuery view URI that will be materialized on each sync trigger based on FeatureView.SyncConfig.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityIdColumns': entityIdColumns, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityIdColumns: pulumi.decodeInput(
        map['entityIdColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
