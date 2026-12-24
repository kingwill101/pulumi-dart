// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources_data_import.dart';
import 'data_collection_rule_data_sources_extension.dart';
import 'data_collection_rule_data_sources_iis_log.dart';
import 'data_collection_rule_data_sources_log_file.dart';
import 'data_collection_rule_data_sources_performance_counter.dart';
import 'data_collection_rule_data_sources_platform_telemetry.dart';
import 'data_collection_rule_data_sources_prometheus_forwarder.dart';
import 'data_collection_rule_data_sources_syslog.dart';
import 'data_collection_rule_data_sources_windows_event_log.dart';
import 'data_collection_rule_data_sources_windows_firewall_log.dart';

class const DataCollectionRuleDataSources({
  /// A `dataImport` block as defined above.
  final pulumi.Input<DataCollectionRuleDataSourcesDataImport?>? dataImport,

  /// One or more `extension` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesExtension>?>? extensions,

  /// One or more `iisLog` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesIisLog>?>? iisLogs,

  /// One or more `logFile` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesLogFile>?>? logFiles,

  /// One or more `performanceCounter` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesPerformanceCounter>?>?
  performanceCounters,

  /// One or more `platformTelemetry` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesPlatformTelemetry>?>?
  platformTelemetries,

  /// One or more `prometheusForwarder` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesPrometheusForwarder>?>?
  prometheusForwarders,

  /// One or more `syslog` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesSyslog>?>? syslogs,

  /// One or more `windowsEventLog` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesWindowsEventLog>?>?
  windowsEventLogs,

  /// One or more `windowsFirewallLog` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataSourcesWindowsFirewallLog>?>?
  windowsFirewallLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataImport':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDataSourcesDataImport,
            Map<String, dynamic>
          >(dataImport, (value) => value.toMap()),
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iisLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesIisLog>,
            List<Map<String, dynamic>>
          >(
            iisLogs,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesIisLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesLogFile>,
            List<Map<String, dynamic>>
          >(
            logFiles,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesLogFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performanceCounters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesPerformanceCounter>,
            List<Map<String, dynamic>>
          >(
            performanceCounters,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesPerformanceCounter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformTelemetries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesPlatformTelemetry>,
            List<Map<String, dynamic>>
          >(
            platformTelemetries,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesPlatformTelemetry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prometheusForwarders':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesPrometheusForwarder>,
            List<Map<String, dynamic>>
          >(
            prometheusForwarders,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesPrometheusForwarder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'syslogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesSyslog>,
            List<Map<String, dynamic>>
          >(
            syslogs,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesSyslog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsEventLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesWindowsEventLog>,
            List<Map<String, dynamic>>
          >(
            windowsEventLogs,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesWindowsEventLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsFirewallLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataSourcesWindowsFirewallLog>,
            List<Map<String, dynamic>>
          >(
            windowsFirewallLogs,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesWindowsFirewallLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataImport: pulumi.decodeOptionalObjectInput(
        map['dataImport'],
        DataCollectionRuleDataSourcesDataImport.fromMap,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesExtension.fromMap,
        ),
      ),
      iisLogs: pulumi.decodeOptionalInput(
        map['iisLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesIisLog.fromMap,
        ),
      ),
      logFiles: pulumi.decodeOptionalInput(
        map['logFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesLogFile.fromMap,
        ),
      ),
      performanceCounters: pulumi.decodeOptionalInput(
        map['performanceCounters'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesPerformanceCounter.fromMap,
        ),
      ),
      platformTelemetries: pulumi.decodeOptionalInput(
        map['platformTelemetries'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesPlatformTelemetry.fromMap,
        ),
      ),
      prometheusForwarders: pulumi.decodeOptionalInput(
        map['prometheusForwarders'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesPrometheusForwarder.fromMap,
        ),
      ),
      syslogs: pulumi.decodeOptionalInput(
        map['syslogs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesSyslog.fromMap,
        ),
      ),
      windowsEventLogs: pulumi.decodeOptionalInput(
        map['windowsEventLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesWindowsEventLog.fromMap,
        ),
      ),
      windowsFirewallLogs: pulumi.decodeOptionalInput(
        map['windowsFirewallLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesWindowsFirewallLog.fromMap,
        ),
      ),
    );
  }
}
