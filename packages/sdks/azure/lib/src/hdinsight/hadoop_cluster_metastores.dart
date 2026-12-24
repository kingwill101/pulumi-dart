// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_metastores_ambari.dart';
import 'hadoop_cluster_metastores_hive.dart';
import 'hadoop_cluster_metastores_oozie.dart';

class const HadoopClusterMetastores({
  /// An `ambari` block as defined below.
  final pulumi.Input<HadoopClusterMetastoresAmbari?>? ambari,

  /// A `hive` block as defined below.
  final pulumi.Input<HadoopClusterMetastoresHive?>? hive,

  /// An `oozie` block as defined below.
  final pulumi.Input<HadoopClusterMetastoresOozie?>? oozie,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambari':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterMetastoresAmbari,
            Map<String, dynamic>
          >(ambari, (value) => value.toMap()),
      'hive':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterMetastoresHive,
            Map<String, dynamic>
          >(hive, (value) => value.toMap()),
      'oozie':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterMetastoresOozie,
            Map<String, dynamic>
          >(oozie, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ambari: pulumi.decodeOptionalObjectInput(
        map['ambari'],
        HadoopClusterMetastoresAmbari.fromMap,
      ),
      hive: pulumi.decodeOptionalObjectInput(
        map['hive'],
        HadoopClusterMetastoresHive.fromMap,
      ),
      oozie: pulumi.decodeOptionalObjectInput(
        map['oozie'],
        HadoopClusterMetastoresOozie.fromMap,
      ),
    );
  }
}
