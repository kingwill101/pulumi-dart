// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_api_oauth2_permission_scope.dart';

class const GetApplicationApi({
  /// A set of application IDs (client IDs), used for bundling consent if you have a solution that contains two parts: a client app and a custom web API app.
  required final pulumi.Input<List<String>> knownClientApplications,

  /// Allows an application to use claims mapping without specifying a custom signing key.
  required final pulumi.Input<bool> mappedClaimsEnabled,

  /// One or more `oauth2PermissionScope` blocks as documented below, to describe delegated permissions exposed by the web API represented by this application.
  required final pulumi.Input<List<GetApplicationApiOauth2PermissionScope>>
  oauth2PermissionScopes,

  /// The access token version expected by this resource. Possible values are `1` or `2`.
  required final pulumi.Input<int> requestedAccessTokenVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knownClientApplications': knownClientApplications,
      'mappedClaimsEnabled': mappedClaimsEnabled,
      'oauth2PermissionScopes':
          pulumi.Input.mapInputValue<
            List<GetApplicationApiOauth2PermissionScope>,
            List<Map<String, dynamic>>
          >(
            oauth2PermissionScopes,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationApiOauth2PermissionScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestedAccessTokenVersion': requestedAccessTokenVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knownClientApplications: pulumi.decodeInput(
        map['knownClientApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mappedClaimsEnabled: pulumi.decodeInput(
        map['mappedClaimsEnabled'],
        pulumi.decodeBool,
      ),
      oauth2PermissionScopes: pulumi.decodeInput(
        map['oauth2PermissionScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationApiOauth2PermissionScope.fromMap,
        ),
      ),
      requestedAccessTokenVersion: pulumi.decodeInput(
        map['requestedAccessTokenVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
