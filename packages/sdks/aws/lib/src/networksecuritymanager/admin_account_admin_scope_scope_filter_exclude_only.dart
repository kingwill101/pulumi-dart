// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AdminAccountAdminScopeScopeFilterExcludeOnly({
  /// Set of AWS account IDs.
  final pulumi.Input<List<String>?>? accounts,

  /// Set of AWS Organizations OU IDs (`ou-...`). Root IDs are not accepted.
  final pulumi.Input<List<String>?>? organizationalUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?accounts,
      'organizationalUnits': ?organizationalUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationalUnits: pulumi.decodeOptionalInput(
        map['organizationalUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
