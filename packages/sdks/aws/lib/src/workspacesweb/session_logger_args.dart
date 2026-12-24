// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_logger_event_filter.dart';
import 'session_logger_log_configuration.dart';

/// {@template pulumi_workspacesweb_session_logger_session_logger_args_doc}
/// The set of arguments for SessionLogger.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_session_logger_session_logger_args_doc}
class const SessionLoggerArgs({
  /// Map of additional encryption context key-value pairs.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// ARN of the customer managed KMS key used to encrypt sensitive information.
  final pulumi.Input<String?>? customerManagedKey,

  /// Human-readable display name for the session logger resource. Forces replacement if changed.
  final pulumi.Input<String?>? displayName,

  /// Event filter that determines which events are logged. See `eventFilter` Block below.
  required final pulumi.Input<SessionLoggerEventFilter> eventFilter,

  /// Configuration block for specifying where logs are delivered. See `logConfiguration` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<SessionLoggerLogConfiguration> logConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'customerManagedKey': ?customerManagedKey,
      'displayName': ?displayName,
      'eventFilter':
          pulumi.Input.mapInputValue<
            SessionLoggerEventFilter,
            Map<String, dynamic>
          >(eventFilter, (value) => value.toMap()),
      'logConfiguration':
          pulumi.Input.mapInputValue<
            SessionLoggerLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEncryptionContext: pulumi.decodeOptionalInput(
        map['additionalEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      eventFilter: pulumi.decodeObjectInput(
        map['eventFilter'],
        SessionLoggerEventFilter.fromMap,
      ),
      logConfiguration: pulumi.decodeObjectInput(
        map['logConfiguration'],
        SessionLoggerLogConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
