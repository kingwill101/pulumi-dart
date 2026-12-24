// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';

/// {@template pulumi_apigee_v1_appgroup_args_doc}
/// The set of arguments for Appgroup.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_appgroup_args_doc}
class const AppgroupArgs({
  /// A list of attributes
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// channel identifier identifies the owner maintaing this grouping.
  final pulumi.Input<String?>? channelId,

  /// A reference to the associated storefront/marketplace.
  final pulumi.Input<String?>? channelUri,

  /// app group name displayed in the UI
  final pulumi.Input<String?>? displayName,

  /// Immutable. Name of the AppGroup. Characters you can use in the name are restricted to: A-Z0-9._\-$ %.
  final pulumi.Input<String?>? name,

  /// Immutable. the org the app group is created
  final pulumi.Input<String?>? organization,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'channelId': ?channelId,
      'channelUri': ?channelUri,
      'displayName': ?displayName,
      'name': ?name,
      'organization': ?organization,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      channelUri: pulumi.decodeOptionalInput(
        map['channelUri'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
