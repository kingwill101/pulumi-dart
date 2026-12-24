// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_data_source_data_import.dart';
import 'get_data_collection_rule_data_source_extension.dart';
import 'get_data_collection_rule_data_source_iis_log.dart';
import 'get_data_collection_rule_data_source_log_file.dart';
import 'get_data_collection_rule_data_source_performance_counter.dart';
import 'get_data_collection_rule_data_source_platform_telemetry.dart';
import 'get_data_collection_rule_data_source_prometheus_forwarder.dart';
import 'get_data_collection_rule_data_source_syslog.dart';
import 'get_data_collection_rule_data_source_windows_event_log.dart';
import 'get_data_collection_rule_data_source_windows_firewall_log.dart';

class const GetDataCollectionRuleDataSource({
  /// A `dataImport` block as defined above.
  required final pulumi.Input<List<GetDataCollectionRuleDataSourceDataImport>>
  dataImports,

  /// One or more `extension` blocks as defined below.
  required final pulumi.Input<List<GetDataCollectionRuleDataSourceExtension>>
  extensions,

  /// One or more `iisLog` blocks as defined below.
  required final pulumi.Input<List<GetDataCollectionRuleDataSourceIisLog>>
  iisLogs,

  /// One or more `logFile` blocks as defined below.
  final pulumi.Input<List<GetDataCollectionRuleDataSourceLogFile>?>? logFiles,

  /// One or more `performanceCounter` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourcePerformanceCounter>
  >
  performanceCounters,

  /// One or more `platformTelemetry` blocks as defined below.
  final pulumi.Input<List<GetDataCollectionRuleDataSourcePlatformTelemetry>?>?
  platformTelemetries,

  /// One or more `prometheusForwarder` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourcePrometheusForwarder>
  >
  prometheusForwarders,

  /// One or more `syslog` blocks as defined below.
  required final pulumi.Input<List<GetDataCollectionRuleDataSourceSyslog>>
  syslogs,

  /// One or more `windowsEventLog` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourceWindowsEventLog>
  >
  windowsEventLogs,

  /// One or more `windowsFirewallLog` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourceWindowsFirewallLog>
  >
  windowsFirewallLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataImports':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceDataImport>,
            List<Map<String, dynamic>>
          >(
            dataImports,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceDataImport,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensions':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iisLogs':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceIisLog>,
            List<Map<String, dynamic>>
          >(
            iisLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceIisLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDataCollectionRuleDataSourceLogFile>,
            List<Map<String, dynamic>>
          >(
            logFiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceLogFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performanceCounters':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourcePerformanceCounter>,
            List<Map<String, dynamic>>
          >(
            performanceCounters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourcePerformanceCounter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformTelemetries':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDataCollectionRuleDataSourcePlatformTelemetry>,
            List<Map<String, dynamic>>
          >(
            platformTelemetries,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourcePlatformTelemetry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prometheusForwarders':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourcePrometheusForwarder>,
            List<Map<String, dynamic>>
          >(
            prometheusForwarders,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourcePrometheusForwarder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'syslogs':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceSyslog>,
            List<Map<String, dynamic>>
          >(
            syslogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceSyslog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsEventLogs':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceWindowsEventLog>,
            List<Map<String, dynamic>>
          >(
            windowsEventLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceWindowsEventLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowsFirewallLogs':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceWindowsFirewallLog>,
            List<Map<String, dynamic>>
          >(
            windowsFirewallLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceWindowsFirewallLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataImports: pulumi.decodeInput(
        map['dataImports'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceDataImport.fromMap,
        ),
      ),
      extensions: pulumi.decodeInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceExtension.fromMap,
        ),
      ),
      iisLogs: pulumi.decodeInput(
        map['iisLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceIisLog.fromMap,
        ),
      ),
      logFiles: pulumi.decodeOptionalInput(
        map['logFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceLogFile.fromMap,
        ),
      ),
      performanceCounters: pulumi.decodeInput(
        map['performanceCounters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourcePerformanceCounter.fromMap,
        ),
      ),
      platformTelemetries: pulumi.decodeOptionalInput(
        map['platformTelemetries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourcePlatformTelemetry.fromMap,
        ),
      ),
      prometheusForwarders: pulumi.decodeInput(
        map['prometheusForwarders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourcePrometheusForwarder.fromMap,
        ),
      ),
      syslogs: pulumi.decodeInput(
        map['syslogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceSyslog.fromMap,
        ),
      ),
      windowsEventLogs: pulumi.decodeInput(
        map['windowsEventLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceWindowsEventLog.fromMap,
        ),
      ),
      windowsFirewallLogs: pulumi.decodeInput(
        map['windowsFirewallLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceWindowsFirewallLog.fromMap,
        ),
      ),
    );
  }
}
