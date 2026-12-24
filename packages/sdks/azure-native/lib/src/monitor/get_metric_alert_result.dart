import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alert_action_response.dart';
import 'metric_alert_multiple_resource_multiple_metric_criteria_response.dart';
import 'metric_alert_single_resource_multiple_metric_criteria_response.dart';
import 'webtest_location_availability_criteria_response.dart';

/// Result data returned by getMetricAlert.
class const GetMetricAlertResult({
  /// the array of actions that are performed when the alert rule becomes active, and when an alert condition is resolved.
  final List<MetricAlertActionResponse>? actions,

  /// the flag that indicates whether the alert should be auto resolved or not. The default is true.
  final bool? autoMitigate,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// defines the specific alert criteria information.
  final dynamic criteria,

  /// the description of the metric alert that will be included in the alert email.
  final String? description,

  /// the flag that indicates whether the metric alert is enabled.
  final bool? enabled,

  /// how often the metric alert is evaluated represented in ISO 8601 duration format.
  final String? evaluationFrequency,

  /// Azure resource Id
  final String? id,

  /// the value indicating whether this alert rule is migrated.
  final bool? isMigrated,

  /// Last time the rule was updated in ISO8601 format.
  final String? lastUpdatedTime,

  /// Resource location
  final String? location,

  /// Azure resource name
  final String? name,

  /// the list of resource id's that this metric alert is scoped to. You cannot change the scope of a metric rule based on logs.
  final List<String>? scopes,

  /// Alert severity {0, 1, 2, 3, 4}
  final int? severity,

  /// Resource tags
  final Map<String, String>? tags,

  /// the region of the target resource(s) on which the alert is created/updated. Mandatory if the scope contains a subscription, resource group, or more than one resource.
  final String? targetResourceRegion,

  /// the resource type of the target resource(s) on which the alert is created/updated. Mandatory if the scope contains a subscription, resource group, or more than one resource.
  final String? targetResourceType,

  /// Azure resource type
  final String? type,

  /// the period of time (in ISO 8601 duration format) that is used to monitor alert activity based on the threshold.
  final String? windowSize,
}) {
  /// Typed view of [criteria].
  GetMetricAlertResultCriteriaUnion? get criteriaValue => pulumi.decodeOptional(
    criteria,
    GetMetricAlertResultCriteriaUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MetricAlertActionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoMitigate': ?autoMitigate,
      'azureApiVersion': ?azureApiVersion,
      'criteria': ?criteria,
      'description': ?description,
      'enabled': ?enabled,
      'evaluationFrequency': ?evaluationFrequency,
      'id': ?id,
      'isMigrated': ?isMigrated,
      'lastUpdatedTime': ?lastUpdatedTime,
      'location': ?location,
      'name': ?name,
      'scopes': ?scopes,
      'severity': ?severity,
      'tags': ?tags,
      'targetResourceRegion': ?targetResourceRegion,
      'targetResourceType': ?targetResourceType,
      'type': ?type,
      'windowSize': ?windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, MetricAlertActionResponse.fromMap),
      ),
      autoMitigate: pulumi.decodeOptional(
        map['autoMitigate'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      criteria: pulumi.decodeOptional(map['criteria'], (value) => value),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      evaluationFrequency: pulumi.decodeOptional(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isMigrated: pulumi.decodeOptional(map['isMigrated'], pulumi.decodeBool),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceRegion: pulumi.decodeOptional(
        map['targetResourceRegion'],
        pulumi.decodeString,
      ),
      targetResourceType: pulumi.decodeOptional(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      windowSize: pulumi.decodeOptional(map['windowSize'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'odataType' wire property.
sealed class GetMetricAlertResultCriteriaUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetMetricAlertResultCriteriaUnion item => item,
    MetricAlertMultipleResourceMultipleMetricCriteriaResponse item =>
      GetMetricAlertResultCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteriaResponse(
        item,
      ),
    MetricAlertSingleResourceMultipleMetricCriteriaResponse item =>
      GetMetricAlertResultCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteriaResponse(
        item,
      ),
    WebtestLocationAvailabilityCriteriaResponse item =>
      GetMetricAlertResultCriteriaUnionAsWebtestLocationAvailabilityCriteriaResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetMetricAlertResultCriteriaUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetMetricAlertResultCriteriaUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['odataType']) {
    'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria' =>
      GetMetricAlertResultCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteriaResponse(
        MetricAlertMultipleResourceMultipleMetricCriteriaResponse.fromMap(map),
      ),
    'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria' =>
      GetMetricAlertResultCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteriaResponse(
        MetricAlertSingleResourceMultipleMetricCriteriaResponse.fromMap(map),
      ),
    'Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria' =>
      GetMetricAlertResultCriteriaUnionAsWebtestLocationAvailabilityCriteriaResponse(
        WebtestLocationAvailabilityCriteriaResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetMetricAlertResultCriteriaUnion discriminator',
    ),
  };
}

final class const GetMetricAlertResultCriteriaUnionAsMetricAlertMultipleResourceMultipleMetricCriteriaResponse(
  final MetricAlertMultipleResourceMultipleMetricCriteriaResponse value,
) extends GetMetricAlertResultCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria',
    ...value.toMap(),
  };
}

final class const GetMetricAlertResultCriteriaUnionAsMetricAlertSingleResourceMultipleMetricCriteriaResponse(
  final MetricAlertSingleResourceMultipleMetricCriteriaResponse value,
) extends GetMetricAlertResultCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType': 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria',
    ...value.toMap(),
  };
}

final class const GetMetricAlertResultCriteriaUnionAsWebtestLocationAvailabilityCriteriaResponse(
  final WebtestLocationAvailabilityCriteriaResponse value,
) extends GetMetricAlertResultCriteriaUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType': 'Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria',
    ...value.toMap(),
  };
}
