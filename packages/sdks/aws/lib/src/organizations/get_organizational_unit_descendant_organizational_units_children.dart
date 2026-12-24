// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationalUnitDescendantOrganizationalUnitsChildren({
  /// ARN of the organizational unit
  required final pulumi.Input<String> arn,

  /// Parent identifier of the organizational units.
  required final pulumi.Input<String> id,

  /// Name of the organizational unit
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'id': id, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
