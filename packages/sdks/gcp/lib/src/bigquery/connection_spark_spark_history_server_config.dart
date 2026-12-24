// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionSparkSparkHistoryServerConfig({
  /// Resource name of an existing Dataproc Cluster to act as a Spark History Server for the connection if the form of projects/[projectId]/regions/[region]/clusters/[clusterName].
  final pulumi.Input<String?>? dataprocCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataprocCluster': ?dataprocCluster};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataprocCluster: pulumi.decodeOptionalInput(
        map['dataprocCluster'],
        pulumi.decodeString,
      ),
    );
  }
}
