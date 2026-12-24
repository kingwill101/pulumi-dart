// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The set of data plane operations permitted through this Role Definition.
class const PermissionSqlResourceSqlRoleDefinitionResponse({
  /// An array of data actions that are allowed.
  final pulumi.Input<List<String>?>? dataActions,

  /// An array of data actions that are denied.
  final pulumi.Input<List<String>?>? notDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataActions': ?dataActions,
      'notDataActions': ?notDataActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataActions: pulumi.decodeOptionalInput(
        map['dataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notDataActions: pulumi.decodeOptionalInput(
        map['notDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
