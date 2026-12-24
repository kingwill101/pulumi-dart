// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_api_product_ref_response.dart';
import 'google_cloud_apigee_v1_attribute_response.dart';

class const GoogleCloudApigeeV1CredentialResponse({
  /// List of API products this credential can be used for.
  required final pulumi.Input<List<GoogleCloudApigeeV1ApiProductRefResponse>>
  apiProducts,

  /// List of attributes associated with this credential.
  required final pulumi.Input<List<GoogleCloudApigeeV1AttributeResponse>>
  attributes,

  /// Consumer key.
  required final pulumi.Input<String> consumerKey,

  /// Secret key.
  required final pulumi.Input<String> consumerSecret,

  /// Time the credential will expire in milliseconds since epoch.
  required final pulumi.Input<String> expiresAt,

  /// Time the credential was issued in milliseconds since epoch.
  required final pulumi.Input<String> issuedAt,

  /// List of scopes to apply to the app. Specified scopes must already exist on the API product that you associate with the app.
  required final pulumi.Input<List<String>> scopes,

  /// Status of the credential. Valid values include `approved` or `revoked`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1ApiProductRefResponse>,
            List<Map<String, dynamic>>
          >(
            apiProducts,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1ApiProductRefResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attributes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1AttributeResponse>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1AttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'consumerKey': consumerKey,
      'consumerSecret': consumerSecret,
      'expiresAt': expiresAt,
      'issuedAt': issuedAt,
      'scopes': scopes,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeInput(
        map['apiProducts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1ApiProductRefResponse.fromMap,
        ),
      ),
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      consumerKey: pulumi.decodeInput(map['consumerKey'], pulumi.decodeString),
      consumerSecret: pulumi.decodeInput(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      issuedAt: pulumi.decodeInput(map['issuedAt'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
