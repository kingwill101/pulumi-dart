// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The teardown task that is next in line to be executed. We support only sequential execution of teardown tasks (i.e. no branching).
class const EnterpriseCrmEventbusProtoNextTeardownTaskResponse({
  /// Name of the next teardown task.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
