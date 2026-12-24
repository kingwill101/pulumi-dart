// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_insights_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_api_insights_account_args_doc}
class const AccountArgs({
  /// The Insights account name
  required final pulumi.Input<String> accountName,

  /// The ID of the agent pool to run account discovery workflows.
  /// If not specified, discovery will use the default agent pool.
  final pulumi.Input<String?>? agentPoolID,

  /// Deprecated: Use scanSchedule instead. Cron expression for scheduling scans.
  final pulumi.Input<String?>? cron,

  /// Reference to an ESC environment containing provider credentials,
  /// in the format 'project/environment' with an optional @version suffix.
  required final pulumi.Input<String> environment,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The cloud provider for the account (e.g., aws, gcp, azure-native).
  required final pulumi.Input<String> provider,

  /// Provider-specific configuration for the account.
  final pulumi.Input<Map<String, dynamic>?>? providerConfig,

  /// Schedule for automated discovery scans (e.g., 'none', 'daily').
  final pulumi.Input<String?>? scanSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'agentPoolID': ?agentPoolID,
      'cron': ?cron,
      'environment': environment,
      'orgName': orgName,
      'provider': provider,
      'providerConfig': ?providerConfig,
      'scanSchedule': ?scanSchedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      agentPoolID: pulumi.decodeOptionalInput(
        map['agentPoolID'],
        pulumi.decodeString,
      ),
      cron: pulumi.decodeOptionalInput(map['cron'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      providerConfig: pulumi.decodeOptionalInput(
        map['providerConfig'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      scanSchedule: pulumi.decodeOptionalInput(
        map['scanSchedule'],
        pulumi.decodeString,
      ),
    );
  }
}
