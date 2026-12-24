// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceModeReplicated({
  /// The amount of replicas of the service. Defaults to `1`
  final pulumi.Input<int?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicas': ?replicas};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
    );
  }
}
