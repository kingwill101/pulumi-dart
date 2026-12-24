// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EligibleRoleAssignmentTicket({
  /// User-supplied ticket number to be included with the request. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? number,

  /// User-supplied ticket system name to be included with the request. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? system,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'number': ?number, 'system': ?system};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeString),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
    );
  }
}
