// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';

/// {@template pulumi_apigee_v1_app_group_app_args_doc}
/// The set of arguments for AppGroupApp.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_app_group_app_args_doc}
class const AppGroupAppArgs({
  /// List of API products associated with the AppGroup app.
  final pulumi.Input<List<String>?>? apiProducts,

  /// Immutable. Name of the parent AppGroup whose resource name format is of syntax (organizations/*/appgroups/*).
  final pulumi.Input<String?>? appGroup,

  /// Immutable. ID of the AppGroup app.
  final pulumi.Input<String?>? appId,
  required final pulumi.Input<String> appgroupId,

  /// List of attributes for the AppGroup app.
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// Callback URL used by OAuth 2.0 authorization servers to communicate authorization codes back to AppGroup apps.
  final pulumi.Input<String?>? callbackUrl,

  /// Immutable. Expiration time, in seconds, for the consumer key that is generated for the AppGroup app. If not set or left to the default value of `-1`, the API key never expires. The expiration time can't be updated after it is set.
  final pulumi.Input<String?>? keyExpiresIn,

  /// Immutable. Name of the AppGroup app whose resource name format is of syntax (organizations/*/appgroups/*/apps/*).
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Scopes to apply to the AppGroup app. The specified scopes must already exist for the API product that you associate with the AppGroup app.
  final pulumi.Input<List<String>?>? scopes,

  /// Status of the App. Valid values include `approved` or `revoked`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts': ?apiProducts,
      'appGroup': ?appGroup,
      'appId': ?appId,
      'appgroupId': appgroupId,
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
      appGroup: pulumi.decodeOptionalInput(
        map['appGroup'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appgroupId: pulumi.decodeInput(map['appgroupId'], pulumi.decodeString),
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
