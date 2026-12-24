// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accesscontextmanager_v1_get_gcp_user_access_binding_args_doc}
/// Arguments for getGcpUserAccessBinding.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1_get_gcp_user_access_binding_args_doc}
class const GetGcpUserAccessBindingArgs({
  required final pulumi.Input<String> gcpUserAccessBindingId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpUserAccessBindingId': gcpUserAccessBindingId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpUserAccessBindingId: pulumi.decodeInput(
        map['gcpUserAccessBindingId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
