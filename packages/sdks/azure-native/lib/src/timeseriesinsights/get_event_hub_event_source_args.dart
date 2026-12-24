// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timeseriesinsights_get_event_hub_event_source_args_doc}
/// Arguments for getEventHubEventSource.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_get_event_hub_event_source_args_doc}
class const GetEventHubEventSourceArgs({
  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// The name of the Time Series Insights event source associated with the specified environment.
  required final pulumi.Input<String> eventSourceName,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'eventSourceName': eventSourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      eventSourceName: pulumi.decodeInput(
        map['eventSourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
