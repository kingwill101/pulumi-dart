// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the Monitor Alert destination for an event subscription.
class const MonitorAlertEventSubscriptionDestinationResponse({
  /// The list of ARM Ids of Action Groups that will be triggered on every Alert fired through this event subscription.
  /// Each resource ARM Id should follow this pattern: /subscriptions/{AzureSubscriptionId}/resourceGroups/{ResourceGroupName}/providers/Microsoft.Insights/actionGroups/{ActionGroupName}.
  final pulumi.Input<List<String>?>? actionGroups,

  /// The description that will be attached to every Alert fired through this event subscription.
  final pulumi.Input<String?>? description,

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'MonitorAlert'.
  required final pulumi.Input<String> endpointType,

  /// The severity that will be attached to every Alert fired through this event subscription.
  /// This field must be provided.
  final pulumi.Input<String?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': ?actionGroups,
      'description': ?description,
      'endpointType': endpointType,
      'severity': ?severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeOptionalInput(
        map['actionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
    );
  }
}
