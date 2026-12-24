// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_insights_scheduled_scan_settings_args_doc}
/// The set of arguments for ScheduledScanSettings.
/// {@endtemplate}
/// {@macro pulumi_api_insights_scheduled_scan_settings_args_doc}
class const ScheduledScanSettingsArgs({
  /// The Insights account name
  required final pulumi.Input<String> accountName,

  /// The batch size for processing resources during the scan.
  final pulumi.Input<int?>? batchSize,

  /// The concurrency level for list operations during the scan.
  final pulumi.Input<int?>? listConcurrency,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Whether the scheduled scan is paused.
  required final pulumi.Input<bool> paused,

  /// The concurrency level for read operations during the scan.
  final pulumi.Input<int?>? readConcurrency,

  /// The timeout duration for read operations, as a Go duration string (e.g., '30s', '5m').
  final pulumi.Input<String?>? readTimeout,

  /// The cron expression defining the scan schedule.
  final pulumi.Input<String?>? scheduleCron,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'batchSize': ?batchSize,
      'listConcurrency': ?listConcurrency,
      'orgName': orgName,
      'paused': paused,
      'readConcurrency': ?readConcurrency,
      'readTimeout': ?readTimeout,
      'scheduleCron': ?scheduleCron,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      listConcurrency: pulumi.decodeOptionalInput(
        map['listConcurrency'],
        pulumi.decodeInt,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      readConcurrency: pulumi.decodeOptionalInput(
        map['readConcurrency'],
        pulumi.decodeInt,
      ),
      readTimeout: pulumi.decodeOptionalInput(
        map['readTimeout'],
        pulumi.decodeString,
      ),
      scheduleCron: pulumi.decodeOptionalInput(
        map['scheduleCron'],
        pulumi.decodeString,
      ),
    );
  }
}
