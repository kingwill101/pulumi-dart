// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_apiproduct_association_response.dart';
import 'google_cloud_apigee_v1_attribute_response.dart';

/// Result data returned by getAppGroupAppKey.
class const GetAppGroupAppKeyResult({
  /// List of API products and its status for which the credential can be used. **Note**: Use UpdateAppGroupAppKeyApiProductRequest API to make the association after the consumer key and secret are created.
  final List<GoogleCloudApigeeV1APIProductAssociationResponse>? apiProducts,

  /// List of attributes associated with the credential.
  final List<GoogleCloudApigeeV1AttributeResponse>? attributes,

  /// Immutable. Consumer key.
  final String? consumerKey,

  /// Secret key.
  final String? consumerSecret,

  /// Time the AppGroup app expires in milliseconds since epoch.
  final String? expiresAt,

  /// Immutable. Expiration time, in seconds, for the consumer key. If not set or left to the default value of `-1`, the API key never expires. The expiration time can't be updated after it is set.
  final String? expiresInSeconds,

  /// Time the AppGroup app was created in milliseconds since epoch.
  final String? issuedAt,

  /// Scopes to apply to the app. The specified scope names must already be defined for the API product that you associate with the app.
  final List<String>? scopes,

  /// Status of the credential. Valid values include `approved` or `revoked`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts': ?switch (apiProducts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1APIProductAssociationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1AttributeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'consumerKey': ?consumerKey,
      'consumerSecret': ?consumerSecret,
      'expiresAt': ?expiresAt,
      'expiresInSeconds': ?expiresInSeconds,
      'issuedAt': ?issuedAt,
      'scopes': ?scopes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeOptional(
        map['apiProducts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1APIProductAssociationResponse.fromMap,
        ),
      ),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      consumerKey: pulumi.decodeOptional(
        map['consumerKey'],
        pulumi.decodeString,
      ),
      consumerSecret: pulumi.decodeOptional(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptional(map['expiresAt'], pulumi.decodeString),
      expiresInSeconds: pulumi.decodeOptional(
        map['expiresInSeconds'],
        pulumi.decodeString,
      ),
      issuedAt: pulumi.decodeOptional(map['issuedAt'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
