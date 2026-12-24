// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HadoopClusterComponentVersion({
  /// The version of Hadoop which should be used for this HDInsight Hadoop Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> hadoop,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hadoop': hadoop};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(hadoop: pulumi.decodeInput(map['hadoop'], pulumi.decodeString));
  }
}
