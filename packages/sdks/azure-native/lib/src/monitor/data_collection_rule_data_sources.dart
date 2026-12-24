// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_sources_spec_data_imports.dart';
import 'extension_data_source.dart';
import 'iis_logs_data_source.dart';
import 'log_files_data_source.dart';
import 'perf_counter_data_source.dart';
import 'platform_telemetry_data_source.dart';
import 'prometheus_forwarder_data_source.dart';
import 'syslog_data_source.dart';
import 'windows_event_log_data_source.dart';
import 'windows_firewall_logs_data_source.dart';

/// The specification of data sources.
/// This property is optional and can be omitted if the rule is meant to be used via direct calls to the provisioned endpoint.
class const DataCollectionRuleDataSources({
  /// Specifications of pull based data sources
  final pulumi.Input<DataSourcesSpecDataImports?>? dataImports,

  /// The list of Azure VM extension data source configurations.
  final pulumi.Input<List<ExtensionDataSource>?>? extensions,

  /// The list of IIS logs source configurations.
  final pulumi.Input<List<IisLogsDataSource>?>? iisLogs,

  /// The list of Log files source configurations.
  final pulumi.Input<List<LogFilesDataSource>?>? logFiles,

  /// The list of performance counter data source configurations.
  final pulumi.Input<List<PerfCounterDataSource>?>? performanceCounters,

  /// The list of platform telemetry configurations
  final pulumi.Input<List<PlatformTelemetryDataSource>?>? platformTelemetry,

  /// The list of Prometheus forwarder data source configurations.
  final pulumi.Input<List<PrometheusForwarderDataSource>?>? prometheusForwarder,

  /// The list of Syslog data source configurations.
  final pulumi.Input<List<SyslogDataSource>?>? syslog,

  /// The list of Windows Event Log data source configurations.
  final pulumi.Input<List<WindowsEventLogDataSource>?>? windowsEventLogs,

  /// The list of Windows Firewall logs source configurations.
  final pulumi.Input<List<WindowsFirewallLogsDataSource>?>? windowsFirewallLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataImports':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourcesSpecDataImports,
            Map<String, dynamic>
          >(dataImports, (value) => value.toMap()),
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionDataSource>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iisLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IisLogsDataSource>,
            List<Map<String, dynamic>>
          >(
            iisLogs,
            (value) =>
                pulumi.Input.encodeList<
                  IisLogsDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogFilesDataSource>,
            List<Map<String, dynamic>>
          >(
            logFiles,
            (value) =>
                pulumi.Input.encodeList<
                  LogFilesDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performanceCounters':
          ?pulumi.Input.mapOptionalInputValue<
            List<PerfCounterDataSource>,
            List<Map<String, dynamic>>
          >(
            performanceCounters,
            (value) =>
                pulumi.Input.encodeList<
                  PerfCounterDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformTelemetry':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlatformTelemetryDataSource>,
            List<Map<String, dynamic>>
          >(
            platformTelemetry,
            (value) =>
                pulumi.Input.encodeList<
                  PlatformTelemetryDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prometheusForwarder':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrometheusForwarderDataSource>,
            List<Map<String, dynamic>>
          >(
            prometheusForwarder,
            (value) =>
                pulumi.Input.encodeList<
                  PrometheusForwarderDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'syslog':
          ?pulumi.Input.mapOptionalInputValue<
            List<SyslogDataSource>,
            List<Map<String, dynamic>>
          >(
            syslog,
            (value) =>
                pulumi.Input.encodeList<SyslogDataSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'windowsEventLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsEventLogDataSource>,
            List<Map<String, dynamic>>
          >(
            windowsEventLogs,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsEventLogDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsFirewallLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsFirewallLogsDataSource>,
            List<Map<String, dynamic>>
          >(
            windowsFirewallLogs,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsFirewallLogsDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataImports: pulumi.decodeOptionalObjectInput(
        map['dataImports'],
        DataSourcesSpecDataImports.fromMap,
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, ExtensionDataSource.fromMap),
      ),
      iisLogs: pulumi.decodeOptionalInput(
        map['iisLogs'],
        (value) => pulumi.decodeObjectList(value, IisLogsDataSource.fromMap),
      ),
      logFiles: pulumi.decodeOptionalInput(
        map['logFiles'],
        (value) => pulumi.decodeObjectList(value, LogFilesDataSource.fromMap),
      ),
      performanceCounters: pulumi.decodeOptionalInput(
        map['performanceCounters'],
        (value) =>
            pulumi.decodeObjectList(value, PerfCounterDataSource.fromMap),
      ),
      platformTelemetry: pulumi.decodeOptionalInput(
        map['platformTelemetry'],
        (value) =>
            pulumi.decodeObjectList(value, PlatformTelemetryDataSource.fromMap),
      ),
      prometheusForwarder: pulumi.decodeOptionalInput(
        map['prometheusForwarder'],
        (value) => pulumi.decodeObjectList(
          value,
          PrometheusForwarderDataSource.fromMap,
        ),
      ),
      syslog: pulumi.decodeOptionalInput(
        map['syslog'],
        (value) => pulumi.decodeObjectList(value, SyslogDataSource.fromMap),
      ),
      windowsEventLogs: pulumi.decodeOptionalInput(
        map['windowsEventLogs'],
        (value) =>
            pulumi.decodeObjectList(value, WindowsEventLogDataSource.fromMap),
      ),
      windowsFirewallLogs: pulumi.decodeOptionalInput(
        map['windowsFirewallLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsFirewallLogsDataSource.fromMap,
        ),
      ),
    );
  }
}
