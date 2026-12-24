// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'output_event_hub_serialization.dart';

/// {@template pulumi_streamanalytics_output_event_hub_output_event_hub_args_doc}
/// The set of arguments for OutputEventHub.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_event_hub_output_event_hub_args_doc}
class const OutputEventHubArgs({
  /// The authentication mode for the Stream Output. Possible values are `Msi` and `ConnectionString`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The name of the Event Hub.
  required final pulumi.Input<String> eventhubName,

  /// The name of the Stream Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The column that is used for the Event Hub partition key.
  final pulumi.Input<String?>? partitionKey,

  /// A list of property columns to add to the Event Hub output.
  final pulumi.Input<List<String>?>? propertyColumns,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `serialization` block as defined below.
  required final pulumi.Input<OutputEventHubSerialization> serialization,

  /// The namespace that is associated with the desired Event Hub, Service Bus Queue, Service Bus Topic, etc.
  required final pulumi.Input<String> servicebusNamespace,

  /// The shared access policy key for the specified shared access policy. Required when `authenticationMode` is set to `ConnectionString`.
  final pulumi.Input<String?>? sharedAccessPolicyKey,

  /// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc. Required when `authenticationMode` is set to `ConnectionString`.
  final pulumi.Input<String?>? sharedAccessPolicyName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'eventhubName': eventhubName,
      'name': ?name,
      'partitionKey': ?partitionKey,
      'propertyColumns': ?propertyColumns,
      'resourceGroupName': resourceGroupName,
      'serialization':
          pulumi.Input.mapInputValue<
            OutputEventHubSerialization,
            Map<String, dynamic>
          >(serialization, (value) => value.toMap()),
      'servicebusNamespace': servicebusNamespace,
      'sharedAccessPolicyKey': ?sharedAccessPolicyKey,
      'sharedAccessPolicyName': ?sharedAccessPolicyName,
      'streamAnalyticsJobName': streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      propertyColumns: pulumi.decodeOptionalInput(
        map['propertyColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeObjectInput(
        map['serialization'],
        OutputEventHubSerialization.fromMap,
      ),
      servicebusNamespace: pulumi.decodeInput(
        map['servicebusNamespace'],
        pulumi.decodeString,
      ),
      sharedAccessPolicyKey: pulumi.decodeOptionalInput(
        map['sharedAccessPolicyKey'],
        pulumi.decodeString,
      ),
      sharedAccessPolicyName: pulumi.decodeOptionalInput(
        map['sharedAccessPolicyName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}
