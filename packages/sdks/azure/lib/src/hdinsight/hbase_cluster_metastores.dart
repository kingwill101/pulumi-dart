// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hbase_cluster_metastores_ambari.dart';
import 'hbase_cluster_metastores_hive.dart';
import 'hbase_cluster_metastores_oozie.dart';

class const HBaseClusterMetastores({
  /// An `ambari` block as defined below.
  final pulumi.Input<HBaseClusterMetastoresAmbari?>? ambari,

  /// A `hive` block as defined below.
  final pulumi.Input<HBaseClusterMetastoresHive?>? hive,

  /// An `oozie` block as defined below.
  final pulumi.Input<HBaseClusterMetastoresOozie?>? oozie,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambari':
          ?pulumi.Input.mapOptionalInputValue<
            HBaseClusterMetastoresAmbari,
            Map<String, dynamic>
          >(ambari, (value) => value.toMap()),
      'hive':
          ?pulumi.Input.mapOptionalInputValue<
            HBaseClusterMetastoresHive,
            Map<String, dynamic>
          >(hive, (value) => value.toMap()),
      'oozie':
          ?pulumi.Input.mapOptionalInputValue<
            HBaseClusterMetastoresOozie,
            Map<String, dynamic>
          >(oozie, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ambari: pulumi.decodeOptionalObjectInput(
        map['ambari'],
        HBaseClusterMetastoresAmbari.fromMap,
      ),
      hive: pulumi.decodeOptionalObjectInput(
        map['hive'],
        HBaseClusterMetastoresHive.fromMap,
      ),
      oozie: pulumi.decodeOptionalObjectInput(
        map['oozie'],
        HBaseClusterMetastoresOozie.fromMap,
      ),
    );
  }
}
