// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_api_oauth2_permission_scope.dart';

class const ApplicationApi({
  /// A set of client IDs, used for bundling consent if you have a solution that contains two parts: a client app and a custom web API app.
  final pulumi.Input<List<String>?>? knownClientApplications,

  /// Allows an application to use claims mapping without specifying a custom signing key. Defaults to `false`.
  final pulumi.Input<bool?>? mappedClaimsEnabled,

  /// One or more `oauth2PermissionScope` blocks as documented below, to describe delegated permissions exposed by the web API represented by this application.
  final pulumi.Input<List<ApplicationApiOauth2PermissionScope>?>?
  oauth2PermissionScopes,

  /// The access token version expected by this resource. Must be one of `1` or `2`, and must be `2` when `signInAudience` is either `AzureADandPersonalMicrosoftAccount` or `PersonalMicrosoftAccount` Defaults to `1`.
  final pulumi.Input<int?>? requestedAccessTokenVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knownClientApplications': ?knownClientApplications,
      'mappedClaimsEnabled': ?mappedClaimsEnabled,
      'oauth2PermissionScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationApiOauth2PermissionScope>,
            List<Map<String, dynamic>>
          >(
            oauth2PermissionScopes,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApiOauth2PermissionScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestedAccessTokenVersion': ?requestedAccessTokenVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knownClientApplications: pulumi.decodeOptionalInput(
        map['knownClientApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mappedClaimsEnabled: pulumi.decodeOptionalInput(
        map['mappedClaimsEnabled'],
        pulumi.decodeBool,
      ),
      oauth2PermissionScopes: pulumi.decodeOptionalInput(
        map['oauth2PermissionScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationApiOauth2PermissionScope.fromMap,
        ),
      ),
      requestedAccessTokenVersion: pulumi.decodeOptionalInput(
        map['requestedAccessTokenVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
