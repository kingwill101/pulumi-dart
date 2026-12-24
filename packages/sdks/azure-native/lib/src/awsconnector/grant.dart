// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grantee.dart';
import 'permission_enum_value.dart';

/// Definition of Grant
class const Grant({
  /// &lt;p&gt;The person being granted permissions.&lt;/p&gt;
  final pulumi.Input<Grantee?>? grantee,

  /// &lt;p&gt;Specifies the permission given to the grantee.&lt;/p&gt;
  final pulumi.Input<PermissionEnumValue?>? permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantee':
          ?pulumi.Input.mapOptionalInputValue<Grantee, Map<String, dynamic>>(
            grantee,
            (value) => value.toMap(),
          ),
      'permission':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionEnumValue,
            Map<String, dynamic>
          >(permission, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantee: pulumi.decodeOptionalObjectInput(
        map['grantee'],
        Grantee.fromMap,
      ),
      permission: pulumi.decodeOptionalObjectInput(
        map['permission'],
        PermissionEnumValue.fromMap,
      ),
    );
  }
}
