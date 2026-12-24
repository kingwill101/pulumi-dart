// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alert_action.dart';
import 'metric_alert_application_insights_web_test_location_availability_criteria.dart';
import 'metric_alert_criteria.dart';
import 'metric_alert_dynamic_criteria.dart';

/// {@template pulumi_monitoring_metric_alert_metric_alert_args_doc}
/// The set of arguments for MetricAlert.
/// {@endtemplate}
/// {@macro pulumi_monitoring_metric_alert_metric_alert_args_doc}
class const MetricAlertArgs({
  /// One or more `action` blocks as defined below.
  final pulumi.Input<List<MetricAlertAction>?>? actions,

  /// A `applicationInsightsWebTestLocationAvailabilityCriteria` block as defined below.
  ///
  /// &gt; **Note:** One of either `criteria`, `dynamicCriteria` or `applicationInsightsWebTestLocationAvailabilityCriteria` must be specified.
  final pulumi.Input<
    MetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria?
  >?
  applicationInsightsWebTestLocationAvailabilityCriteria,

  /// Should the alerts in this Metric Alert be auto resolved? Defaults to `true`.
  final pulumi.Input<bool?>? autoMitigate,

  /// One or more (static) `criteria` blocks as defined below.
  ///
  /// &gt; **Note:** One of either `criteria`, `dynamicCriteria` or `applicationInsightsWebTestLocationAvailabilityCriteria` must be specified.
  final pulumi.Input<List<MetricAlertCriteria>?>? criterias,

  /// The description of this Metric Alert.
  final pulumi.Input<String?>? description,

  /// A `dynamicCriteria` block as defined below.
  ///
  /// &gt; **Note:** One of either `criteria`, `dynamicCriteria` or `applicationInsightsWebTestLocationAvailabilityCriteria` must be specified.
  final pulumi.Input<MetricAlertDynamicCriteria?>? dynamicCriteria,

  /// Should this Metric Alert be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The evaluation frequency of this Metric Alert, represented in ISO 8601 duration format. Possible values are `PT1M`, `PT5M`, `PT15M`, `PT30M` and `PT1H`. Defaults to `PT1M`.
  final pulumi.Input<String?>? frequency,

  /// The name of the Metric Alert. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Metric Alert instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A set of strings of resource IDs at which the metric criteria should be applied.
  required final pulumi.Input<List<String>> scopes,

  /// The severity of this Metric Alert. Possible values are `0`, `1`, `2`, `3` and `4`. Defaults to `3`.
  final pulumi.Input<int?>? severity,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The location of the target resource.
  ///
  /// &gt; **Note:** This is Required when using a Subscription as scope, a Resource Group as scope or Multiple Scopes.
  final pulumi.Input<String?>? targetResourceLocation,

  /// The resource type (e.g. `Microsoft.Compute/virtualMachines`) of the target resource.
  ///
  /// &gt; **Note:** This is Required when using a Subscription as scope, a Resource Group as scope or Multiple Scopes.
  final pulumi.Input<String?>? targetResourceType,

  /// The period of time that is used to monitor alert activity, represented in ISO 8601 duration format. This value must be greater than `frequency`. Possible values are `PT1M`, `PT5M`, `PT15M`, `PT30M`, `PT1H`, `PT6H`, `PT12H` and `P1D`. Defaults to `PT5M`.
  final pulumi.Input<String?>? windowSize,
}) {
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
      'applicationInsightsWebTestLocationAvailabilityCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria,
            Map<String, dynamic>
          >(
            applicationInsightsWebTestLocationAvailabilityCriteria,
            (value) => value.toMap(),
          ),
      'autoMitigate': ?autoMitigate,
      'criterias':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricAlertCriteria>,
            List<Map<String, dynamic>>
          >(
            criterias,
            (value) =>
                pulumi.Input.encodeList<
                  MetricAlertCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'dynamicCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAlertDynamicCriteria,
            Map<String, dynamic>
          >(dynamicCriteria, (value) => value.toMap()),
      'enabled': ?enabled,
      'frequency': ?frequency,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'scopes': scopes,
      'severity': ?severity,
      'tags': ?tags,
      'targetResourceLocation': ?targetResourceLocation,
      'targetResourceType': ?targetResourceType,
      'windowSize': ?windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, MetricAlertAction.fromMap),
      ),
      applicationInsightsWebTestLocationAvailabilityCriteria: pulumi
          .decodeOptionalObjectInput(
            map['applicationInsightsWebTestLocationAvailabilityCriteria'],
            MetricAlertApplicationInsightsWebTestLocationAvailabilityCriteria
                .fromMap,
          ),
      autoMitigate: pulumi.decodeOptionalInput(
        map['autoMitigate'],
        pulumi.decodeBool,
      ),
      criterias: pulumi.decodeOptionalInput(
        map['criterias'],
        (value) => pulumi.decodeObjectList(value, MetricAlertCriteria.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dynamicCriteria: pulumi.decodeOptionalObjectInput(
        map['dynamicCriteria'],
        MetricAlertDynamicCriteria.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceLocation: pulumi.decodeOptionalInput(
        map['targetResourceLocation'],
        pulumi.decodeString,
      ),
      targetResourceType: pulumi.decodeOptionalInput(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
      windowSize: pulumi.decodeOptionalInput(
        map['windowSize'],
        pulumi.decodeString,
      ),
    );
  }
}
