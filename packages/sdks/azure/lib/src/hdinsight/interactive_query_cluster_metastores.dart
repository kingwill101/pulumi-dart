// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interactive_query_cluster_metastores_ambari.dart';
import 'interactive_query_cluster_metastores_hive.dart';
import 'interactive_query_cluster_metastores_oozie.dart';

class const InteractiveQueryClusterMetastores({
  /// An `ambari` block as defined below.
  final pulumi.Input<InteractiveQueryClusterMetastoresAmbari?>? ambari,

  /// A `hive` block as defined below.
  final pulumi.Input<InteractiveQueryClusterMetastoresHive?>? hive,

  /// An `oozie` block as defined below.
  final pulumi.Input<InteractiveQueryClusterMetastoresOozie?>? oozie,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambari':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterMetastoresAmbari,
            Map<String, dynamic>
          >(ambari, (value) => value.toMap()),
      'hive':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterMetastoresHive,
            Map<String, dynamic>
          >(hive, (value) => value.toMap()),
      'oozie':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterMetastoresOozie,
            Map<String, dynamic>
          >(oozie, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ambari: pulumi.decodeOptionalObjectInput(
        map['ambari'],
        InteractiveQueryClusterMetastoresAmbari.fromMap,
      ),
      hive: pulumi.decodeOptionalObjectInput(
        map['hive'],
        InteractiveQueryClusterMetastoresHive.fromMap,
      ),
      oozie: pulumi.decodeOptionalObjectInput(
        map['oozie'],
        InteractiveQueryClusterMetastoresOozie.fromMap,
      ),
    );
  }
}
