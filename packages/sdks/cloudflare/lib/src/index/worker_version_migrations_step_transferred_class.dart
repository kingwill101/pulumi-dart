// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionMigrationsStepTransferredClass({
  final pulumi.Input<String?>? from,
  final pulumi.Input<String?>? fromScript,
  final pulumi.Input<String?>? to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from': ?from,
      'fromScript': ?fromScript,
      'to': ?to,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalInput(map['from'], pulumi.decodeString),
      fromScript: pulumi.decodeOptionalInput(
        map['fromScript'],
        pulumi.decodeString,
      ),
      to: pulumi.decodeOptionalInput(map['to'], pulumi.decodeString),
    );
  }
}
