// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_cluster_metastores_ambari.dart';
import 'kafka_cluster_metastores_hive.dart';
import 'kafka_cluster_metastores_oozie.dart';

class const KafkaClusterMetastores({
  /// An `ambari` block as defined below.
  final pulumi.Input<KafkaClusterMetastoresAmbari?>? ambari,

  /// A `hive` block as defined below.
  final pulumi.Input<KafkaClusterMetastoresHive?>? hive,

  /// An `oozie` block as defined below.
  final pulumi.Input<KafkaClusterMetastoresOozie?>? oozie,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambari':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterMetastoresAmbari,
            Map<String, dynamic>
          >(ambari, (value) => value.toMap()),
      'hive':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterMetastoresHive,
            Map<String, dynamic>
          >(hive, (value) => value.toMap()),
      'oozie':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterMetastoresOozie,
            Map<String, dynamic>
          >(oozie, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ambari: pulumi.decodeOptionalObjectInput(
        map['ambari'],
        KafkaClusterMetastoresAmbari.fromMap,
      ),
      hive: pulumi.decodeOptionalObjectInput(
        map['hive'],
        KafkaClusterMetastoresHive.fromMap,
      ),
      oozie: pulumi.decodeOptionalObjectInput(
        map['oozie'],
        KafkaClusterMetastoresOozie.fromMap,
      ),
    );
  }
}
