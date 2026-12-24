// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SparkClusterComponentVersion({
  /// The version of Spark which should be used for this HDInsight Spark Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> spark,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'spark': spark};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(spark: pulumi.decodeInput(map['spark'], pulumi.decodeString));
  }
}
