// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_insights_log_export_policy_insights_log_export_policy_args_doc}
/// The set of arguments for InsightsLogExportPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_insights_log_export_policy_insights_log_export_policy_args_doc}
class InsightsLogExportPolicyArgs {
  /// The UUID of the log export destination that receives the logs.
  final pulumi.Input<String> destinationUuid;
  /// Whether logs are exported by this policy. Defaults to `true`.
  final pulumi.Input<bool?>? enabled;
  /// The policy's display name. Must be unique within the team.
  final pulumi.Input<String?>? name;
  /// The region whose logs are exported. Changing this forces a new resource.
  final pulumi.Input<String> region;
  /// Resource URNs whose logs are exported (for example
  /// `do:droplet:12345`). Empty selects all logs of the team in the region. At most 100 URNs.
  ///
  /// &gt; On update, `resourceUrns` always replaces the stored list. Clearing it selects
  /// all logs in the region.
  final pulumi.Input<List<String>?>? resourceUrns;

  /// Creates a new [InsightsLogExportPolicyArgs].
  /// [destinationUuid] The UUID of the log export destination that receives the logs.
  /// [enabled] Whether logs are exported by this policy. Defaults to `true`.
  /// [name] The policy's display name. Must be unique within the team.
  /// [region] The region whose logs are exported. Changing this forces a new resource.
  /// [resourceUrns] Resource URNs whose logs are exported (for example
  const InsightsLogExportPolicyArgs({
    required this.destinationUuid,
    this.enabled,
    this.name,
    required this.region,
    this.resourceUrns,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationUuid': destinationUuid,
      'enabled': ?enabled,
      'name': ?name,
      'region': region,
      'resourceUrns': ?resourceUrns,
    };
  }

  factory InsightsLogExportPolicyArgs.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportPolicyArgs(
      destinationUuid: pulumi.Input.fromValue(map['destinationUuid'] as String),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: pulumi.Input.fromValue(map['region'] as String),
      resourceUrns: (() { final guardedValue = map['resourceUrns']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
    );
  }
}
