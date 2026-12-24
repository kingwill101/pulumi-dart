// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_grant_scoped_action_resource_row_scope_group_row_scope.dart';

class const AccessGrantScopedActionResourceRowScopeGroup({
  /// Row filter. 1-20 blocks. See below.
  required final pulumi.Input<
    List<AccessGrantScopedActionResourceRowScopeGroupRowScope>
  >
  rowScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rowScopes':
          pulumi.Input.mapInputValue<
            List<AccessGrantScopedActionResourceRowScopeGroupRowScope>,
            List<Map<String, dynamic>>
          >(
            rowScopes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessGrantScopedActionResourceRowScopeGroupRowScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rowScopes: pulumi.decodeInput(
        map['rowScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessGrantScopedActionResourceRowScopeGroupRowScope.fromMap,
        ),
      ),
    );
  }
}
