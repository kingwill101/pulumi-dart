// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';

/// Result data returned by getAppgroup.
class const GetAppgroupResult({
  /// Internal identifier that cannot be edited
  final String? appGroupId,

  /// A list of attributes
  final List<GoogleCloudApigeeV1AttributeResponse>? attributes,

  /// channel identifier identifies the owner maintaing this grouping.
  final String? channelId,

  /// A reference to the associated storefront/marketplace.
  final String? channelUri,

  /// Created time as milliseconds since epoch.
  final String? createdAt,

  /// app group name displayed in the UI
  final String? displayName,

  /// Modified time as milliseconds since epoch.
  final String? lastModifiedAt,

  /// Immutable. Name of the AppGroup. Characters you can use in the name are restricted to: A-Z0-9._\-$ %.
  final String? name,

  /// Immutable. the org the app group is created
  final String? organization,

  /// Valid values are `active` or `inactive`. Note that the status of the AppGroup should be updated via UpdateAppGroupRequest by setting the action as `active` or `inactive`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appGroupId': ?appGroupId,
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1AttributeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'channelId': ?channelId,
      'channelUri': ?channelUri,
      'createdAt': ?createdAt,
      'displayName': ?displayName,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'organization': ?organization,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appGroupId: pulumi.decodeOptional(map['appGroupId'], pulumi.decodeString),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      channelId: pulumi.decodeOptional(map['channelId'], pulumi.decodeString),
      channelUri: pulumi.decodeOptional(map['channelUri'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
