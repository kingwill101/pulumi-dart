import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alert_action.dart';
import 'metric_alert_multiple_resource_multiple_metric_criteria.dart';
import 'metric_alert_single_resource_multiple_metric_criteria.dart';
import 'webtest_location_availability_criteria.dart';

/// {@template pulumi_monitor_metric_alert_args_doc}
/// The set of arguments for MetricAlert.
/// {@endtemplate}
/// {@macro pulumi_monitor_metric_alert_args_doc}
class const MetricAlertArgs({
  /// the array of actions that are performed when the alert rule becomes active, and when an alert condition is resolved.
  final pulumi.Input<List<MetricAlertAction>?>? actions,

  /// the flag that indicates whether the alert should be auto resolved or not. The default is true.
  final pulumi.Input<bool?>? autoMitigate,

  /// defines the specific alert criteria information.
  required final pulumi.Input<dynamic> criteria,

  /// the description of the metric alert that will be included in the alert email.
  final pulumi.Input<String?>? description,

  /// the flag that indicates whether the metric alert is enabled.
  required final pulumi.Input<bool> enabled,

  /// how often the metric alert is evaluated represented in ISO 8601 duration format.
  required final pulumi.Input<String> evaluationFrequency,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,

  /// the list of resource id's that this metric alert is scoped to. You cannot change the scope of a metric rule based on logs.
  required final pulumi.Input<List<String>> scopes,

  /// Alert severity {0, 1, 2, 3, 4}
  required final pulumi.Input<int> severity,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// the region of the target resource(s) on which the alert is created/updated. Mandatory if the scope contains a subscription, resource group, or more than one resource.
  final pulumi.Input<String?>? targetResourceRegion,

  /// the resource type of the target resource(s) on which the alert is created/updated. Mandatory if the scope contains a subscription, resource group, or more than one resource.
  final pulumi.Input<String?>? targetResourceType,

  /// the period of time (in ISO 8601 duration format) that is used to monitor alert activity based on the threshold.
  required final pulumi.Input<String> windowSize,
}) {
  /// Typed view of [criteria].
  pulumi.Output<MetricAlertArgsCriteriaUnion> get criteriaValue =>
      pulumi.decodeUnionInput<MetricAlertArgsCriteriaUnion>(
        criteria,
        MetricAlertArgsCriteriaUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricAlertAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  MetricAlertAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoMitigate': ?autoMitigate,
      'criteria': criteria,
      'description': ?description,
      'enabled': enabled,
      'evaluationFrequency': evaluationFrequency,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'scopes': scopes,
      'severity': severity,
      'tags': ?tags,
      'targetResourceRegion': ?targetResourceRegion,
      'targetResourceType': ?targetResourceType,
      'windowSize': windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, MetricAlertAction.fromMap),
      ),
      autoMitigate: pulumi.decodeOptionalInput(
        map['autoMitigate'],
        pulumi.decodeBool,
      ),
      criteria: pulumi.decodeInput(map['criteria'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      evaluationFrequency: pulumi.decodeInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceRegion: pulumi.decodeOptionalInput(
        map['targetResourceRegion'],
        pulumi.decodeString,
      ),
      targetResourceType: pulumi.decodeOptionalInput(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
      windowSize: pulumi.decodeInput(map['windowSize'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'odataType' wire property.
sealed class MetricAlertArgsCriteriaUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MetricAlertArgsCriteriaUnion item => item,
    MetricAlertMultipleResourceMultipleMetricCriteria item =>
      MetricAlertArgsCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteria(
        item,
      ),
    MetricAlertSingleResourceMultipleMetricCriteria item =>
      MetricAlertArgsCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteria(
        item,
      ),
    WebtestLocationAvailabilityCriteria item =>
      MetricAlertArgsCriteriaUnionAsWebtestLocationAvailabilityCriteria(item),
    Map map => pulumi.decodeObject(map, MetricAlertArgsCriteriaUnion.fromMap),
    _ => throw FormatException('Invalid MetricAlertArgsCriteriaUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['odataType']) {
    'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria' =>
      MetricAlertArgsCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteria(
        MetricAlertMultipleResourceMultipleMetricCriteria.fromMap(map),
      ),
    'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria' =>
      MetricAlertArgsCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteria(
        MetricAlertSingleResourceMultipleMetricCriteria.fromMap(map),
      ),
    'Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria' =>
      MetricAlertArgsCriteriaUnionAsWebtestLocationAvailabilityCriteria(
        WebtestLocationAvailabilityCriteria.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MetricAlertArgsCriteriaUnion discriminator',
    ),
  };
}

final class const MetricAlertArgsCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteria(
  final MetricAlertMultipleResourceMultipleMetricCriteria value,
) extends MetricAlertArgsCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria',
    ...value.toMap(),
  };
}

final class const MetricAlertArgsCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteria(
  final MetricAlertSingleResourceMultipleMetricCriteria value,
) extends MetricAlertArgsCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria',
    ...value.toMap(),
  };
}

final class const MetricAlertArgsCriteriaUnionAsWebtestLocationAvailabilityCriteria(
  final WebtestLocationAvailabilityCriteria value,
) extends MetricAlertArgsCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType': 'Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria',
    ...value.toMap(),
  };
}
