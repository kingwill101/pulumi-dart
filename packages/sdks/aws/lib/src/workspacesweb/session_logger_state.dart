// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_logger_event_filter.dart';
import 'session_logger_log_configuration.dart';

/// Input properties used for looking up and filtering SessionLogger resources.
class const SessionLoggerState({
  /// Map of additional encryption context key-value pairs.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// List of ARNs of the web portals associated with the session logger.
  final pulumi.Input<List<String>?>? associatedPortalArns,

  /// ARN of the customer managed KMS key used to encrypt sensitive information.
  final pulumi.Input<String?>? customerManagedKey,

  /// Human-readable display name for the session logger resource. Forces replacement if changed.
  final pulumi.Input<String?>? displayName,

  /// Event filter that determines which events are logged. See `eventFilter` Block below.
  final pulumi.Input<SessionLoggerEventFilter?>? eventFilter,

  /// Configuration block for specifying where logs are delivered. See `logConfiguration` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<SessionLoggerLogConfiguration?>? logConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the session logger.
  final pulumi.Input<String?>? sessionLoggerArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'associatedPortalArns': ?associatedPortalArns,
      'customerManagedKey': ?customerManagedKey,
      'displayName': ?displayName,
      'eventFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SessionLoggerEventFilter,
            Map<String, dynamic>
          >(eventFilter, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SessionLoggerLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'region': ?region,
      'sessionLoggerArn': ?sessionLoggerArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      eventFilter: pulumi.decodeOptionalObjectInput(
        map['eventFilter'],
        SessionLoggerEventFilter.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        SessionLoggerLogConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionLoggerArn: pulumi.decodeOptionalInput(
        map['sessionLoggerArn'],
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
    );
  }
}
