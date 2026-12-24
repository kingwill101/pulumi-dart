// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultContainer({
  /// Select which Durable Object class should get this container attached.
  required final pulumi.Input<String> className,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'className': className};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
    );
  }
}
