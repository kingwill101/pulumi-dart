// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// `QuotaLimit` defines a specific limit that applies over a specified duration for a limit type. There can be at most one limit for a duration and limit type combination defined within a `QuotaGroup`.
class const QuotaLimitResponse({
  /// Default number of tokens that can be consumed during the specified duration. This is the number of tokens assigned when a client application developer activates the service for his/her project. Specifying a value of 0 will block all requests. This can be used if you are provisioning quota to selected consumers and blocking others. Similarly, a value of -1 will indicate an unlimited quota. No other negative values are allowed. Used by group-based quotas only.
  required final pulumi.Input<String> defaultLimit,

  /// Optional. User-visible, extended description for this quota limit. Should be used only when more context is needed to understand this limit than provided by the limit's display name (see: `display_name`).
  required final pulumi.Input<String> description,

  /// User-visible display name for this limit. Optional. If not set, the UI will provide a default display name based on the quota configuration. This field can be used to override the default display name generated from the configuration.
  required final pulumi.Input<String> displayName,

  /// Duration of this limit in textual notation. Must be "100s" or "1d". Used by group-based quotas only.
  required final pulumi.Input<String> duration,

  /// Free tier value displayed in the Developers Console for this limit. The free tier is the number of tokens that will be subtracted from the billed amount when billing is enabled. This field can only be set on a limit with duration "1d", in a billable group; it is invalid on any other limit. If this field is not set, it defaults to 0, indicating that there is no free tier for this service. Used by group-based quotas only.
  required final pulumi.Input<String> freeTier,

  /// Maximum number of tokens that can be consumed during the specified duration. Client application developers can override the default limit up to this maximum. If specified, this value cannot be set to a value less than the default limit. If not specified, it is set to the default limit. To allow clients to apply overrides with no upper bound, set this to -1, indicating unlimited maximum quota. Used by group-based quotas only.
  required final pulumi.Input<String> maxLimit,

  /// The name of the metric this quota limit applies to. The quota limits with the same metric will be checked together during runtime. The metric must be defined within the service config.
  required final pulumi.Input<String> metric,

  /// Name of the quota limit. The name must be provided, and it must be unique within the service. The name can only include alphanumeric characters as well as '-'. The maximum length of the limit name is 64 characters.
  required final pulumi.Input<String> name,

  /// Specify the unit of the quota limit. It uses the same syntax as Metric.unit. The supported unit kinds are determined by the quota backend system. Here are some examples: * "1/min/{project}" for quota per minute per project. Note: the order of unit components is insignificant. The "1" at the beginning is required to follow the metric unit syntax.
  required final pulumi.Input<String> unit,

  /// Tiered limit values. You must specify this as a key:value pair, with an integer value that is the maximum number of requests allowed for the specified unit. Currently only STANDARD is supported.
  required final pulumi.Input<Map<String, String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLimit': defaultLimit,
      'description': description,
      'displayName': displayName,
      'duration': duration,
      'freeTier': freeTier,
      'maxLimit': maxLimit,
      'metric': metric,
      'name': name,
      'unit': unit,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLimit: pulumi.decodeInput(
        map['defaultLimit'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      freeTier: pulumi.decodeInput(map['freeTier'], pulumi.decodeString),
      maxLimit: pulumi.decodeInput(map['maxLimit'], pulumi.decodeString),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
