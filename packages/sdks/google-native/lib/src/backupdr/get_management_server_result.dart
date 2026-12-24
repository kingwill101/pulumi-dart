// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_uriresponse.dart';
import 'network_config_response.dart';
import 'workforce_identity_based_management_uriresponse.dart';
import 'workforce_identity_based_oauth2_client_idresponse.dart';

/// Result data returned by getManagementServer.
class const GetManagementServerResult({
  /// The time when the instance was created.
  final String? createTime,

  /// Optional. The description of the ManagementServer instance (2048 characters or less).
  final String? description,

  /// Optional. Server specified ETag for the ManagementServer resource to prevent simultaneous updates from overwiting each other.
  final String? etag,

  /// Optional. Resource labels to represent user provided metadata. Labels currently defined: 1. migrate_from_go= If set to true, the MS is created in migration ready mode.
  final Map<String, String>? labels,

  /// The hostname or ip address of the exposed AGM endpoints, used by clients to connect to AGM/RD graphical user interface and APIs.
  final ManagementURIResponse? managementUri,

  /// The resource name.
  final String? name,

  /// VPC networks to which the ManagementServer instance is connected. For this version, only a single network is supported.
  final List<NetworkConfigResponse>? networks,

  /// The OAuth 2.0 client id is required to make API calls to the BackupDR instance API of this ManagementServer. This is the value that should be provided in the ‘aud’ field of the OIDC ID Token (see openid specification https://openid.net/specs/openid-connect-core-1_0.html#IDToken).
  final String? oauth2ClientId,

  /// The ManagementServer state.
  final String? state,

  /// The type of the ManagementServer resource.
  final String? type,

  /// The time when the instance was updated.
  final String? updateTime,

  /// The hostnames of the exposed AGM endpoints for both types of user i.e. 1p and 3p, used to connect AGM/RM UI.
  final WorkforceIdentityBasedManagementURIResponse?
  workforceIdentityBasedManagementUri,

  /// The OAuth client IDs for both types of user i.e. 1p and 3p.
  final WorkforceIdentityBasedOAuth2ClientIDResponse?
  workforceIdentityBasedOauth2ClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'managementUri': ?managementUri?.toMap(),
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NetworkConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'oauth2ClientId': ?oauth2ClientId,
      'state': ?state,
      'type': ?type,
      'updateTime': ?updateTime,
      'workforceIdentityBasedManagementUri':
          ?workforceIdentityBasedManagementUri?.toMap(),
      'workforceIdentityBasedOauth2ClientId':
          ?workforceIdentityBasedOauth2ClientId?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managementUri: pulumi.decodeNullableObject(
        map['managementUri'],
        ManagementURIResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkConfigResponse.fromMap),
      ),
      oauth2ClientId: pulumi.decodeOptional(
        map['oauth2ClientId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workforceIdentityBasedManagementUri: pulumi.decodeNullableObject(
        map['workforceIdentityBasedManagementUri'],
        WorkforceIdentityBasedManagementURIResponse.fromMap,
      ),
      workforceIdentityBasedOauth2ClientId: pulumi.decodeNullableObject(
        map['workforceIdentityBasedOauth2ClientId'],
        WorkforceIdentityBasedOAuth2ClientIDResponse.fromMap,
      ),
    );
  }
}
