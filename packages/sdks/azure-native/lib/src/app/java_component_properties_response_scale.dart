// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Java component scaling configurations
class const JavaComponentPropertiesResponseScale({
  /// Optional. Maximum number of Java component replicas
  final pulumi.Input<int?>? maxReplicas,

  /// Optional. Minimum number of Java component replicas. Defaults to 1 if not set
  final pulumi.Input<int?>? minReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': ?maxReplicas,
      'minReplicas': ?minReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeOptionalInput(
        map['maxReplicas'],
        pulumi.decodeInt,
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
    );
  }
}
