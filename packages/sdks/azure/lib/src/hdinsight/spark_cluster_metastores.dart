// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_cluster_metastores_ambari.dart';
import 'spark_cluster_metastores_hive.dart';
import 'spark_cluster_metastores_oozie.dart';

class const SparkClusterMetastores({
  /// An `ambari` block as defined below.
  final pulumi.Input<SparkClusterMetastoresAmbari?>? ambari,

  /// A `hive` block as defined below.
  final pulumi.Input<SparkClusterMetastoresHive?>? hive,

  /// An `oozie` block as defined below.
  final pulumi.Input<SparkClusterMetastoresOozie?>? oozie,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambari':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterMetastoresAmbari,
            Map<String, dynamic>
          >(ambari, (value) => value.toMap()),
      'hive':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterMetastoresHive,
            Map<String, dynamic>
          >(hive, (value) => value.toMap()),
      'oozie':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterMetastoresOozie,
            Map<String, dynamic>
          >(oozie, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ambari: pulumi.decodeOptionalObjectInput(
        map['ambari'],
        SparkClusterMetastoresAmbari.fromMap,
      ),
      hive: pulumi.decodeOptionalObjectInput(
        map['hive'],
        SparkClusterMetastoresHive.fromMap,
      ),
      oozie: pulumi.decodeOptionalObjectInput(
        map['oozie'],
        SparkClusterMetastoresOozie.fromMap,
      ),
    );
  }
}
