// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_settings_cookie_synchronization_configuration.dart';
import 'user_settings_toolbar_configuration.dart';

/// Input properties used for looking up and filtering UserSettings resources.
class const UserSettingsState({
  /// Additional encryption context for the user settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// List of web portal ARNs associated with the user settings.
  final pulumi.Input<List<String>?>? associatedPortalArns,

  /// Configuration that specifies which cookies should be synchronized from the end user's local browser to the remote browser. Detailed below.
  final pulumi.Input<UserSettingsCookieSynchronizationConfiguration?>?
  cookieSynchronizationConfiguration,

  /// Whether the user can copy text from the streaming session to the local device. Valid values are `Enabled` or `Disabled`.
  final pulumi.Input<String?>? copyAllowed,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

  /// Whether the user can use deep links that open automatically when connecting to a session. Valid values are `Enabled` or `Disabled`.
  final pulumi.Input<String?>? deepLinkAllowed,

  /// Amount of time that a streaming session remains active after users disconnect. Value must be between 1 and 600 minutes.
  final pulumi.Input<int?>? disconnectTimeoutInMinutes,

  /// Whether the user can download files from the streaming session to the local device. Valid values are `Enabled` or `Disabled`.
  final pulumi.Input<String?>? downloadAllowed,

  /// Amount of time that users can be idle before they are disconnected from their streaming session. Value must be between 0 and 60 minutes.
  final pulumi.Input<int?>? idleDisconnectTimeoutInMinutes,

  /// Whether the user can paste text from the local device to the streaming session. Valid values are `Enabled` or `Disabled`.
  final pulumi.Input<String?>? pasteAllowed,

  /// Whether the user can print to the local device. Valid values are `Enabled` or `Disabled`.
  final pulumi.Input<String?>? printAllowed,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration of the toolbar. Detailed below.
  final pulumi.Input<UserSettingsToolbarConfiguration?>? toolbarConfiguration,

  /// Whether the user can upload files from the local device to the streaming session. Valid values are `Enabled` or `Disabled`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? uploadAllowed,

  /// ARN of the user settings resource.
  final pulumi.Input<String?>? userSettingsArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'associatedPortalArns': ?associatedPortalArns,
      'cookieSynchronizationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            UserSettingsCookieSynchronizationConfiguration,
            Map<String, dynamic>
          >(cookieSynchronizationConfiguration, (value) => value.toMap()),
      'copyAllowed': ?copyAllowed,
      'customerManagedKey': ?customerManagedKey,
      'deepLinkAllowed': ?deepLinkAllowed,
      'disconnectTimeoutInMinutes': ?disconnectTimeoutInMinutes,
      'downloadAllowed': ?downloadAllowed,
      'idleDisconnectTimeoutInMinutes': ?idleDisconnectTimeoutInMinutes,
      'pasteAllowed': ?pasteAllowed,
      'printAllowed': ?printAllowed,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'toolbarConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            UserSettingsToolbarConfiguration,
            Map<String, dynamic>
          >(toolbarConfiguration, (value) => value.toMap()),
      'uploadAllowed': ?uploadAllowed,
      'userSettingsArn': ?userSettingsArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEncryptionContext: pulumi.decodeOptionalInput(
        map['additionalEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      associatedPortalArns: pulumi.decodeOptionalInput(
        map['associatedPortalArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cookieSynchronizationConfiguration: pulumi.decodeOptionalObjectInput(
        map['cookieSynchronizationConfiguration'],
        UserSettingsCookieSynchronizationConfiguration.fromMap,
      ),
      copyAllowed: pulumi.decodeOptionalInput(
        map['copyAllowed'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      deepLinkAllowed: pulumi.decodeOptionalInput(
        map['deepLinkAllowed'],
        pulumi.decodeString,
      ),
      disconnectTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['disconnectTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      downloadAllowed: pulumi.decodeOptionalInput(
        map['downloadAllowed'],
        pulumi.decodeString,
      ),
      idleDisconnectTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleDisconnectTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      pasteAllowed: pulumi.decodeOptionalInput(
        map['pasteAllowed'],
        pulumi.decodeString,
      ),
      printAllowed: pulumi.decodeOptionalInput(
        map['printAllowed'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      toolbarConfiguration: pulumi.decodeOptionalObjectInput(
        map['toolbarConfiguration'],
        UserSettingsToolbarConfiguration.fromMap,
      ),
      uploadAllowed: pulumi.decodeOptionalInput(
        map['uploadAllowed'],
        pulumi.decodeString,
      ),
      userSettingsArn: pulumi.decodeOptionalInput(
        map['userSettingsArn'],
        pulumi.decodeString,
      ),
    );
  }
}
