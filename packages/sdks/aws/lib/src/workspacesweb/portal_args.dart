// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'portal_timeouts.dart';

/// {@template pulumi_workspacesweb_portal_portal_args_doc}
/// The set of arguments for Portal.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_portal_portal_args_doc}
class const PortalArgs({
  /// Additional encryption context for the customer managed key. Forces replacement if changed.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// Authentication type for the portal. Valid values: `Standard`, `IAM_Identity_Center`.
  final pulumi.Input<String?>? authenticationType,

  /// ARN of the browser settings to use for the portal.
  final pulumi.Input<String?>? browserSettingsArn,

  /// ARN of the customer managed key. Forces replacement if changed.
  final pulumi.Input<String?>? customerManagedKey,

  /// Display name of the portal.
  final pulumi.Input<String?>? displayName,

  /// Instance type for the portal. Valid values: `standard.regular`, `standard.large`.
  final pulumi.Input<String?>? instanceType,

  /// Maximum number of concurrent sessions for the portal.
  final pulumi.Input<int?>? maxConcurrentSessions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<PortalTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'authenticationType': ?authenticationType,
      'browserSettingsArn': ?browserSettingsArn,
      'customerManagedKey': ?customerManagedKey,
      'displayName': ?displayName,
      'instanceType': ?instanceType,
      'maxConcurrentSessions': ?maxConcurrentSessions,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PortalTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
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
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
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
      maxConcurrentSessions: pulumi.decodeOptionalInput(
        map['maxConcurrentSessions'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PortalTimeouts.fromMap,
      ),
    );
  }
}
