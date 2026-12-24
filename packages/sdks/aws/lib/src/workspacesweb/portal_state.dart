// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'portal_timeouts.dart';

/// Input properties used for looking up and filtering Portal resources.
class const PortalState({
  /// Additional encryption context for the customer managed key. Forces replacement if changed.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// Authentication type for the portal. Valid values: `Standard`, `IAM_Identity_Center`.
  final pulumi.Input<String?>? authenticationType,

  /// ARN of the browser settings to use for the portal.
  final pulumi.Input<String?>? browserSettingsArn,

  /// Browser type of the portal.
  final pulumi.Input<String?>? browserType,

  /// Creation date of the portal.
  final pulumi.Input<String?>? creationDate,

  /// ARN of the customer managed key. Forces replacement if changed.
  final pulumi.Input<String?>? customerManagedKey,

  /// ARN of the data protection settings associated with the portal.
  final pulumi.Input<String?>? dataProtectionSettingsArn,

  /// Display name of the portal.
  final pulumi.Input<String?>? displayName,

  /// Instance type for the portal. Valid values: `standard.regular`, `standard.large`.
  final pulumi.Input<String?>? instanceType,

  /// ARN of the IP access settings associated with the portal.
  final pulumi.Input<String?>? ipAccessSettingsArn,

  /// Maximum number of concurrent sessions for the portal.
  final pulumi.Input<int?>? maxConcurrentSessions,

  /// ARN of the network settings associated with the portal.
  final pulumi.Input<String?>? networkSettingsArn,

  /// ARN of the portal.
  final pulumi.Input<String?>? portalArn,

  /// Endpoint URL of the portal.
  final pulumi.Input<String?>? portalEndpoint,

  /// Status of the portal.
  final pulumi.Input<String?>? portalStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Renderer type of the portal.
  final pulumi.Input<String?>? rendererType,

  /// ARN of the session logger associated with the portal.
  final pulumi.Input<String?>? sessionLoggerArn,

  /// Reason for the current status of the portal.
  final pulumi.Input<String?>? statusReason,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<PortalTimeouts?>? timeouts,

  /// ARN of the trust store associated with the portal.
  final pulumi.Input<String?>? trustStoreArn,

  /// ARN of the user access logging settings associated with the portal.
  final pulumi.Input<String?>? userAccessLoggingSettingsArn,

  /// ARN of the user settings associated with the portal.
  final pulumi.Input<String?>? userSettingsArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'authenticationType': ?authenticationType,
      'browserSettingsArn': ?browserSettingsArn,
      'browserType': ?browserType,
      'creationDate': ?creationDate,
      'customerManagedKey': ?customerManagedKey,
      'dataProtectionSettingsArn': ?dataProtectionSettingsArn,
      'displayName': ?displayName,
      'instanceType': ?instanceType,
      'ipAccessSettingsArn': ?ipAccessSettingsArn,
      'maxConcurrentSessions': ?maxConcurrentSessions,
      'networkSettingsArn': ?networkSettingsArn,
      'portalArn': ?portalArn,
      'portalEndpoint': ?portalEndpoint,
      'portalStatus': ?portalStatus,
      'region': ?region,
      'rendererType': ?rendererType,
      'sessionLoggerArn': ?sessionLoggerArn,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PortalTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trustStoreArn': ?trustStoreArn,
      'userAccessLoggingSettingsArn': ?userAccessLoggingSettingsArn,
      'userSettingsArn': ?userSettingsArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEncryptionContext: pulumi.decodeOptionalInput(
        map['additionalEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      browserSettingsArn: pulumi.decodeOptionalInput(
        map['browserSettingsArn'],
        pulumi.decodeString,
      ),
      browserType: pulumi.decodeOptionalInput(
        map['browserType'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      dataProtectionSettingsArn: pulumi.decodeOptionalInput(
        map['dataProtectionSettingsArn'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipAccessSettingsArn: pulumi.decodeOptionalInput(
        map['ipAccessSettingsArn'],
        pulumi.decodeString,
      ),
      maxConcurrentSessions: pulumi.decodeOptionalInput(
        map['maxConcurrentSessions'],
        pulumi.decodeInt,
      ),
      networkSettingsArn: pulumi.decodeOptionalInput(
        map['networkSettingsArn'],
        pulumi.decodeString,
      ),
      portalArn: pulumi.decodeOptionalInput(
        map['portalArn'],
        pulumi.decodeString,
      ),
      portalEndpoint: pulumi.decodeOptionalInput(
        map['portalEndpoint'],
        pulumi.decodeString,
      ),
      portalStatus: pulumi.decodeOptionalInput(
        map['portalStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rendererType: pulumi.decodeOptionalInput(
        map['rendererType'],
        pulumi.decodeString,
      ),
      sessionLoggerArn: pulumi.decodeOptionalInput(
        map['sessionLoggerArn'],
        pulumi.decodeString,
      ),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PortalTimeouts.fromMap,
      ),
      trustStoreArn: pulumi.decodeOptionalInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
      userAccessLoggingSettingsArn: pulumi.decodeOptionalInput(
        map['userAccessLoggingSettingsArn'],
        pulumi.decodeString,
      ),
      userSettingsArn: pulumi.decodeOptionalInput(
        map['userSettingsArn'],
        pulumi.decodeString,
      ),
    );
  }
}
