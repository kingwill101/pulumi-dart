// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';
import 'google_cloud_apigee_v1_credential_response.dart';

/// Result data returned by getDeveloperApp.
class const GetDeveloperAppResult({
  /// List of API products associated with the developer app.
  final List<String>? apiProducts,

  /// Developer app family.
  final String? appFamily,

  /// ID of the developer app.
  final String? appId,

  /// List of attributes for the developer app.
  final List<GoogleCloudApigeeV1AttributeResponse>? attributes,

  /// Callback URL used by OAuth 2.0 authorization servers to communicate authorization codes back to developer apps.
  final String? callbackUrl,

  /// Time the developer app was created in milliseconds since epoch.
  final String? createdAt,

  /// Set of credentials for the developer app consisting of the consumer key/secret pairs associated with the API products.
  final List<GoogleCloudApigeeV1CredentialResponse>? credentials,

  /// ID of the developer.
  final String? developerId,

  /// Expiration time, in milliseconds, for the consumer key that is generated for the developer app. If not set or left to the default value of `-1`, the API key never expires. The expiration time can't be updated after it is set.
  final String? keyExpiresIn,

  /// Time the developer app was modified in milliseconds since epoch.
  final String? lastModifiedAt,

  /// Name of the developer app.
  final String? name,

  /// Scopes to apply to the developer app. The specified scopes must already exist for the API product that you associate with the developer app.
  final List<String>? scopes,

  /// Status of the credential. Valid values include `approved` or `revoked`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts': ?apiProducts,
      'appFamily': ?appFamily,
      'appId': ?appId,
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1AttributeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'callbackUrl': ?callbackUrl,
      'createdAt': ?createdAt,
      'credentials': ?switch (credentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1CredentialResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'developerId': ?developerId,
      'keyExpiresIn': ?keyExpiresIn,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'scopes': ?scopes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeOptional(
        map['apiProducts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appFamily: pulumi.decodeOptional(map['appFamily'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      callbackUrl: pulumi.decodeOptional(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      credentials: pulumi.decodeOptional(
        map['credentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1CredentialResponse.fromMap,
        ),
      ),
      developerId: pulumi.decodeOptional(
        map['developerId'],
        pulumi.decodeString,
      ),
      keyExpiresIn: pulumi.decodeOptional(
        map['keyExpiresIn'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
