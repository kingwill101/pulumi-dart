// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterInsights({
  /// Boolean flag indicating whether the cluster's logs are sent to Insights. Setting this to `false` records an explicit opt-out. If not specified, the API does not record an opt-in and defaults to `false`.
  final pulumi.Input<bool?>? logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logs': ?logs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalInput(map['logs'], pulumi.decodeBool),
    );
  }
}
