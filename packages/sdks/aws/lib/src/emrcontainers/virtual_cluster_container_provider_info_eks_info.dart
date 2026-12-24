// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualClusterContainerProviderInfoEksInfo({
  /// The namespace where the EMR Containers cluster is running
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': ?namespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
