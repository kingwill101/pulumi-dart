// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionExportsReconciliationTransferPending({
  /// The target-side class name awaiting transfer.
  final pulumi.Input<String?>? class_,

  /// The source script the namespace will be transferred from.
  final pulumi.Input<String?>? from,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'class': ?class_, 'from': ?from};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      class_: pulumi.decodeOptionalInput(map['class'], pulumi.decodeString),
      from: pulumi.decodeOptionalInput(map['from'], pulumi.decodeString),
    );
  }
}
