// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a shared dataset. It is an existing BigQuery dataset with a collection of objects such as tables and views that you want to share with subscribers. When subscriber's subscribe to a listing, Analytics Hub creates a linked dataset in the subscriber's project. A Linked dataset is an opaque, read-only BigQuery dataset that serves as a _symbolic link_ to a shared dataset.
class const BigQueryDatasetSourceResponseAnalyticshubV1beta1({
  /// Resource name of the dataset source for this listing. e.g. `projects/myproject/datasets/123`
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
