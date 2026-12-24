// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_access_endpoint.dart';
import 'stack_application_settings.dart';
import 'stack_storage_connector.dart';
import 'stack_streaming_experience_settings.dart';
import 'stack_user_setting.dart';

/// Input properties used for looking up and filtering Stack resources.
class const StackState({
  /// Set of configuration blocks defining the interface VPC endpoints. Users of the stack can connect to AppStream 2.0 only through the specified endpoints. See `accessEndpoints` below.
  final pulumi.Input<List<StackAccessEndpoint>?>? accessEndpoints,

  /// Settings for application settings persistence. See `applicationSettings` below.
  final pulumi.Input<StackApplicationSettings?>? applicationSettings,

  /// ARN of the AppStream stack.
  final pulumi.Input<String?>? arn,

  /// Date and time, in UTC and extended RFC 3339 format, when the stack was created.
  final pulumi.Input<String?>? createdTime,

  /// Description for the AppStream stack.
  final pulumi.Input<String?>? description,

  /// Stack name to display.
  final pulumi.Input<String?>? displayName,

  /// Domains where AppStream 2.0 streaming sessions can be embedded in an iframe. You must approve the domains that you want to host embedded AppStream 2.0 streaming sessions.
  final pulumi.Input<List<String>?>? embedHostDomains,

  /// URL that users are redirected to after they click the Send Feedback link. If no URL is specified, no Send Feedback link is displayed. .
  final pulumi.Input<String?>? feedbackUrl,

  /// Unique name for the AppStream stack.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// URL that users are redirected to after their streaming session ends.
  final pulumi.Input<String?>? redirectUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the storage connectors to enable. See `storageConnectors` below.
  final pulumi.Input<List<StackStorageConnector>?>? storageConnectors,

  /// Streaming protocol you want your stack to prefer. This can be UDP or TCP. Currently, UDP is only supported in the Windows native client. See `streamingExperienceSettings` below.
  final pulumi.Input<StackStreamingExperienceSettings?>?
  streamingExperienceSettings,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for the actions that are enabled or disabled for users during their streaming sessions. If not provided, these settings are configured automatically by AWS. If provided, the configuration should include a block for each configurable action. See `userSettings` below.
  final pulumi.Input<List<StackUserSetting>?>? userSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<StackAccessEndpoint>,
            List<Map<String, dynamic>>
          >(
            accessEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  StackAccessEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StackApplicationSettings,
            Map<String, dynamic>
          >(applicationSettings, (value) => value.toMap()),
      'arn': ?arn,
      'createdTime': ?createdTime,
      'description': ?description,
      'displayName': ?displayName,
      'embedHostDomains': ?embedHostDomains,
      'feedbackUrl': ?feedbackUrl,
      'name': ?name,
      'redirectUrl': ?redirectUrl,
      'region': ?region,
      'storageConnectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<StackStorageConnector>,
            List<Map<String, dynamic>>
          >(
            storageConnectors,
            (value) =>
                pulumi.Input.encodeList<
                  StackStorageConnector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'streamingExperienceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StackStreamingExperienceSettings,
            Map<String, dynamic>
          >(streamingExperienceSettings, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<StackUserSetting>,
            List<Map<String, dynamic>>
          >(
            userSettings,
            (value) =>
                pulumi.Input.encodeList<StackUserSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoints: pulumi.decodeOptionalInput(
        map['accessEndpoints'],
        (value) => pulumi.decodeObjectList(value, StackAccessEndpoint.fromMap),
      ),
      applicationSettings: pulumi.decodeOptionalObjectInput(
        map['applicationSettings'],
        StackApplicationSettings.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      embedHostDomains: pulumi.decodeOptionalInput(
        map['embedHostDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      feedbackUrl: pulumi.decodeOptionalInput(
        map['feedbackUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageConnectors: pulumi.decodeOptionalInput(
        map['storageConnectors'],
        (value) =>
            pulumi.decodeObjectList(value, StackStorageConnector.fromMap),
      ),
      streamingExperienceSettings: pulumi.decodeOptionalObjectInput(
        map['streamingExperienceSettings'],
        StackStreamingExperienceSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userSettings: pulumi.decodeOptionalInput(
        map['userSettings'],
        (value) => pulumi.decodeObjectList(value, StackUserSetting.fromMap),
      ),
    );
  }
}
