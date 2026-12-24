// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_user_access_binding_scoped_access_setting_scope_client_scope.dart';

class const GcpUserAccessBindingScopedAccessSettingScope({
  /// Optional. Client scope for this access scope.
  /// Structure is documented below.
  final pulumi.Input<GcpUserAccessBindingScopedAccessSettingScopeClientScope?>?
  clientScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientScope':
          ?pulumi.Input.mapOptionalInputValue<
            GcpUserAccessBindingScopedAccessSettingScopeClientScope,
            Map<String, dynamic>
          >(clientScope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientScope: pulumi.decodeOptionalObjectInput(
        map['clientScope'],
        GcpUserAccessBindingScopedAccessSettingScopeClientScope.fromMap,
      ),
    );
  }
}
