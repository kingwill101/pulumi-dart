// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigExistingBucket({
  /// Name of the Cloud Storage bucket to import.
  required final pulumi.Input<String> bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString));
  }
}
