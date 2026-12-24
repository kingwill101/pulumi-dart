// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_neo_usage_cap_args_doc}
/// The set of arguments for UsageCap.
/// {@endtemplate}
/// {@macro pulumi_api_neo_usage_cap_args_doc}
class const UsageCapArgs({
  /// Monthly cap in US-dollar cents. Must be at least 1000 ($10, the self-serve floor) and at most 100_000_000 ($1M). Outside that range the call returns 400.
  required final pulumi.Input<int> capCents,

  /// Whether to send threshold-warning emails (50/80/95/100% of the cap) to billing admins. Omit (null) to leave the current setting unchanged; new caps default to enabled.
  final pulumi.Input<bool?>? notificationsEnabled,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capCents': capCents,
      'notificationsEnabled': ?notificationsEnabled,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capCents: pulumi.decodeInput(map['capCents'], pulumi.decodeInt),
      notificationsEnabled: pulumi.decodeOptionalInput(
        map['notificationsEnabled'],
        pulumi.decodeBool,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
