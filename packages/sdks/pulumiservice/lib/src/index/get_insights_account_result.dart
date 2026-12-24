// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_provider.dart';
import 'scan_schedule.dart';

/// Result data returned by getInsightsAccount.
class GetInsightsAccountResult {
  /// Name of the insights account.
  final String? accountName;

  /// The ESC environment used for provider credentials. Format: 'project/environment' with optional '@version' suffix (e.g., 'my-project/prod-env' or 'my-project/prod-env@v1.0').
  final String? environment;

  /// The insights account identifier.
  final String? insightsAccountId;

  /// The organization's name.
  final String? organizationName;

  /// The cloud provider for scanning.
  final CloudProvider? provider;

  /// Provider-specific configuration as a JSON object. For AWS, specify regions to scan: {"regions": ["us-west-1", "us-west-2"]}.
  final Map<String, dynamic>? providerConfig;

  /// Schedule for automated scanning. Use 'daily' for daily scans, '12h' for scans every twelve hours, or 'none' to disable scheduled scanning. Defaults to 'none'.
  final ScanSchedule? scanSchedule;

  /// Whether scheduled scanning is enabled.
  final bool? scheduledScanEnabled;

  /// Key-value tags to associate with the insights account.
  final Map<String, String>? tags;

  /// Creates a new [GetInsightsAccountResult].
  /// [accountName] Name of the insights account.
  /// [environment] The ESC environment used for provider credentials. Format: 'project/environment' with optional '@version' suffix (e.g., 'my-project/prod-env' or 'my-project/prod-env@v1.0').
  /// [insightsAccountId] The insights account identifier.
  /// [organizationName] The organization's name.
  /// [provider] The cloud provider for scanning.
  /// [providerConfig] Provider-specific configuration as a JSON object. For AWS, specify regions to scan: {"regions": ["us-west-1", "us-west-2"]}.
  /// [scanSchedule] Schedule for automated scanning. Use 'daily' for daily scans, '12h' for scans every twelve hours, or 'none' to disable scheduled scanning. Defaults to 'none'.
  /// [scheduledScanEnabled] Whether scheduled scanning is enabled.
  /// [tags] Key-value tags to associate with the insights account.
  new({
    this.accountName,
    this.environment,
    this.insightsAccountId,
    this.organizationName,
    this.provider,
    this.providerConfig,
    ScanSchedule? scanSchedule,
    this.scheduledScanEnabled,
    this.tags,
  }) : scanSchedule = scanSchedule ?? ScanSchedule.fromValue('none');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'environment': ?environment,
      'insightsAccountId': ?insightsAccountId,
      'organizationName': ?organizationName,
      'provider': ?provider?.wireValue,
      'providerConfig': ?providerConfig,
      'scanSchedule': ?scanSchedule?.wireValue,
      'scheduledScanEnabled': ?scheduledScanEnabled,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      insightsAccountId: pulumi.decodeOptional(
        map['insightsAccountId'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeOptional(
        map['organizationName'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeEnumOptional(
        map['provider'],
        CloudProvider.fromValue,
      ),
      providerConfig: pulumi.decodeOptional(
        map['providerConfig'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      scanSchedule: pulumi.decodeEnumOptional(
        map['scanSchedule'],
        ScanSchedule.fromValue,
      ),
      scheduledScanEnabled: pulumi.decodeOptional(
        map['scheduledScanEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
