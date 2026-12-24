// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KafkaClusterComponentVersion({
  /// The version of Kafka which should be used for this HDInsight Kafka Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kafka,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kafka': kafka};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kafka: pulumi.decodeInput(map['kafka'], pulumi.decodeString));
  }
}
