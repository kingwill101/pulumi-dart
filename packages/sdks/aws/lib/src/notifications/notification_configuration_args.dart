// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notifications_notification_configuration_notification_configuration_args_doc}
/// The set of arguments for NotificationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_notifications_notification_configuration_notification_configuration_args_doc}
class const NotificationConfigurationArgs({
  /// Aggregation preference of the NotificationConfiguration. Valid values: `LONG` (aggregate notifications for 12 hours), `SHORT` (aggregate notifications for 5 minutes), `NONE` (don't aggregate notifications). Default: `NONE`.
  final pulumi.Input<String?>? aggregationDuration,

  /// Description of the NotificationConfiguration. Length constraints: Minimum length of 0, maximum length of 256.
  required final pulumi.Input<String> description,

  /// Name of the NotificationConfiguration. Supports RFC 3986's unreserved characters. Length constraints: Minimum length of 1, maximum length of 64. Pattern: `[A-Za-z0-9_\-]+`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Map of tags to assign to the resource. A tag is a string-to-string map of key-value pairs. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationDuration': ?aggregationDuration,
      'description': description,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationDuration: pulumi.decodeOptionalInput(
        map['aggregationDuration'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
