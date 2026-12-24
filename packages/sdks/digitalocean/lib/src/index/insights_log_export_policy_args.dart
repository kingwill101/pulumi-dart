// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_insights_log_export_policy_insights_log_export_policy_args_doc}
/// The set of arguments for InsightsLogExportPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_insights_log_export_policy_insights_log_export_policy_args_doc}
class const InsightsLogExportPolicyArgs({
  /// The UUID of the log export destination that receives the logs.
  required final pulumi.Input<String> destinationUuid,

  /// Whether logs are exported by this policy. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The policy's display name. Must be unique within the team.
  final pulumi.Input<String?>? name,

  /// The region whose logs are exported. Changing this forces a new resource.
  required final pulumi.Input<String> region,

  /// Resource URNs whose logs are exported (for example
  /// `do:droplet:12345`). Empty selects all logs of the team in the region. At most 100 URNs.
  ///
  /// &gt; On update, `resourceUrns` always replaces the stored list. Clearing it selects
  /// all logs in the region.
  final pulumi.Input<List<String>?>? resourceUrns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationUuid': destinationUuid,
      'enabled': ?enabled,
      'name': ?name,
      'region': region,
      'resourceUrns': ?resourceUrns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationUuid: pulumi.decodeInput(
        map['destinationUuid'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceUrns: pulumi.decodeOptionalInput(
        map['resourceUrns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
