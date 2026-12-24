// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_client_permissions_response.dart';

/// Options related to how clients making requests on behalf of a tenant should be configured.
class const GoogleCloudIdentitytoolkitAdminV2ClientPermissionConfigResponse({
  /// Configuration related to restricting a user's ability to affect their account.
  required final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2ClientPermissionsResponse
  >
  permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions':
          pulumi.Input.mapInputValue<
            GoogleCloudIdentitytoolkitAdminV2ClientPermissionsResponse,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        GoogleCloudIdentitytoolkitAdminV2ClientPermissionsResponse.fromMap,
      ),
    );
  }
}
