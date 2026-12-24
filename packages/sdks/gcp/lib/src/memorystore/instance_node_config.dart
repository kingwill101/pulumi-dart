// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceNodeConfig({
  /// (Output)
  /// Output only. Memory size in GB of the node.
  final pulumi.Input<double?>? sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeGb': ?sizeGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeNumber),
    );
  }
}
