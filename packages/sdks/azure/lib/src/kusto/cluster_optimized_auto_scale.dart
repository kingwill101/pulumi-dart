// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOptimizedAutoScale({
  /// The maximum number of allowed instances. Possible values range between `0` and `1000`.
  required final pulumi.Input<int> maximumInstances,

  /// The minimum number of allowed instances. Possible values range between `0` and `1000`.
  required final pulumi.Input<int> minimumInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumInstances': maximumInstances,
      'minimumInstances': minimumInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumInstances: pulumi.decodeInput(
        map['maximumInstances'],
        pulumi.decodeInt,
      ),
      minimumInstances: pulumi.decodeInput(
        map['minimumInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
