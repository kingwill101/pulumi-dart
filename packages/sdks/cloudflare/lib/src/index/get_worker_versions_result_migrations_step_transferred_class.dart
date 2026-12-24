// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultMigrationsStepTransferredClass({
  required final pulumi.Input<String> from,
  required final pulumi.Input<String> fromScript,
  required final pulumi.Input<String> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'fromScript': fromScript, 'to': to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      fromScript: pulumi.decodeInput(map['fromScript'], pulumi.decodeString),
      to: pulumi.decodeInput(map['to'], pulumi.decodeString),
    );
  }
}
