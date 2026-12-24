// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grantee_response.dart';
import 'permission_enum_value_response.dart';

/// Definition of Grant
class const GrantResponse({
  /// &lt;p&gt;The person being granted permissions.&lt;/p&gt;
  final pulumi.Input<GranteeResponse?>? grantee,

  /// &lt;p&gt;Specifies the permission given to the grantee.&lt;/p&gt;
  final pulumi.Input<PermissionEnumValueResponse?>? permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantee':
          ?pulumi.Input.mapOptionalInputValue<
            GranteeResponse,
            Map<String, dynamic>
          >(grantee, (value) => value.toMap()),
      'permission':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionEnumValueResponse,
            Map<String, dynamic>
          >(permission, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantee: pulumi.decodeOptionalObjectInput(
        map['grantee'],
        GranteeResponse.fromMap,
      ),
      permission: pulumi.decodeOptionalObjectInput(
        map['permission'],
        PermissionEnumValueResponse.fromMap,
      ),
    );
  }
}
