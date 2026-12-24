// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_user_access_binding_scoped_access_setting_scope_client_scope_restricted_client_application.dart';
import 'gcp_user_access_binding_scoped_access_setting_scope_client_scope_restricted_project.dart';

class const GcpUserAccessBindingScopedAccessSettingScopeClientScope({
  /// Optional. The application that is subject to this binding's scope. Only one of clientId or name should be specified.
  /// Structure is documented below.
  final pulumi.Input<
    GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedClientApplication?
  >?
  restrictedClientApplication,

  /// Optional. The Google Cloud project that is subject to this binding's scope.
  /// Structure is documented below.
  final pulumi.Input<
    GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedProject?
  >?
  restrictedProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'restrictedClientApplication':
          ?pulumi.Input.mapOptionalInputValue<
            GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedClientApplication,
            Map<String, dynamic>
          >(restrictedClientApplication, (value) => value.toMap()),
      'restrictedProject':
          ?pulumi.Input.mapOptionalInputValue<
            GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedProject,
            Map<String, dynamic>
          >(restrictedProject, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      restrictedClientApplication: pulumi.decodeOptionalObjectInput(
        map['restrictedClientApplication'],
        GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedClientApplication
            .fromMap,
      ),
      restrictedProject: pulumi.decodeOptionalObjectInput(
        map['restrictedProject'],
        GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedProject
            .fromMap,
      ),
    );
  }
}
