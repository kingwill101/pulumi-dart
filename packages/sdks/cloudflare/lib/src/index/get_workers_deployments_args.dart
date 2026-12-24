// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_deployments_get_workers_deployments_args_doc}
/// Arguments for getWorkersDeployments.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_deployments_get_workers_deployments_args_doc}
class const GetWorkersDeploymentsArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,

  /// Start of the deployment creation time range, inclusive.
  final pulumi.Input<String?>? since,

  /// End of the deployment creation time range, inclusive.
  final pulumi.Input<String?>? until,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'maxItems': ?maxItems,
      'scriptName': scriptName,
      'since': ?since,
      'until': ?until,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      since: pulumi.decodeOptionalInput(map['since'], pulumi.decodeString),
      until: pulumi.decodeOptionalInput(map['until'], pulumi.decodeString),
    );
  }
}
