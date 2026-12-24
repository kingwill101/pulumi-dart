// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';

/// {@template pulumi_apigee_v1_developer_app_args_doc}
/// The set of arguments for DeveloperApp.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_developer_app_args_doc}
class const DeveloperAppArgs({
  /// List of API products associated with the developer app.
  final pulumi.Input<List<String>?>? apiProducts,

  /// Developer app family.
  final pulumi.Input<String?>? appFamily,

  /// ID of the developer app.
  final pulumi.Input<String?>? appId,

  /// List of attributes for the developer app.
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// Callback URL used by OAuth 2.0 authorization servers to communicate authorization codes back to developer apps.
  final pulumi.Input<String?>? callbackUrl,

  /// ID of the developer.
  required final pulumi.Input<String> developerId,

  /// Expiration time, in milliseconds, for the consumer key that is generated for the developer app. If not set or left to the default value of `-1`, the API key never expires. The expiration time can't be updated after it is set.
  final pulumi.Input<String?>? keyExpiresIn,

  /// Name of the developer app.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Scopes to apply to the developer app. The specified scopes must already exist for the API product that you associate with the developer app.
  final pulumi.Input<List<String>?>? scopes,

  /// Status of the credential. Valid values include `approved` or `revoked`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts': ?apiProducts,
      'appFamily': ?appFamily,
      'appId': ?appId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Attribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Attribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'callbackUrl': ?callbackUrl,
      'developerId': developerId,
      'keyExpiresIn': ?keyExpiresIn,
      'name': ?name,
      'organizationId': organizationId,
      'scopes': ?scopes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeOptionalInput(
        map['apiProducts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appFamily: pulumi.decodeOptionalInput(
        map['appFamily'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
      callbackUrl: pulumi.decodeOptionalInput(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      developerId: pulumi.decodeInput(map['developerId'], pulumi.decodeString),
      keyExpiresIn: pulumi.decodeOptionalInput(
        map['keyExpiresIn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
