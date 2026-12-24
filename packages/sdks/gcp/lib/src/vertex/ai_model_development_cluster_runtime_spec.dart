// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterRuntimeSpec({
  /// The default service account used by the cluster when running any workloads
  /// on it. If not specified, the default compute engine service account will be
  /// used.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccount': ?serviceAccount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
