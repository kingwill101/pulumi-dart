// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_loganalytics_data_source_windows_event_data_source_windows_event_args_doc}
/// The set of arguments for DataSourceWindowsEvent.
/// {@endtemplate}
/// {@macro pulumi_loganalytics_data_source_windows_event_data_source_windows_event_args_doc}
class const DataSourceWindowsEventArgs({
  /// Specifies the name of the Windows Event Log to collect events from.
  required final pulumi.Input<String> eventLogName,

  /// Specifies an array of event types applied to the specified event log. Possible values include `Error`, `Warning` and `Information`.
  required final pulumi.Input<List<String>> eventTypes,

  /// The name which should be used for this Log Analytics Windows Event DataSource. Changing this forces a new Log Analytics Windows Event DataSource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Log Analytics Windows Event DataSource should exist. Changing this forces a new Log Analytics Windows Event DataSource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Log Analytics Workspace where the Log Analytics Windows Event DataSource should exist. Changing this forces a new Log Analytics Windows Event DataSource to be created.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventLogName': eventLogName,
      'eventTypes': eventTypes,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventLogName: pulumi.decodeInput(
        map['eventLogName'],
        pulumi.decodeString,
      ),
      eventTypes: pulumi.decodeInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
