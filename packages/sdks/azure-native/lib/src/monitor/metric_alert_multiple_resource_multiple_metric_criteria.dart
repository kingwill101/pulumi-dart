import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_metric_criteria.dart';
import 'metric_criteria.dart';

/// Specifies the metric alert criteria for multiple resource that has multiple metric criteria.
class const MetricAlertMultipleResourceMultipleMetricCriteria({
  /// the list of multiple metric criteria for this 'all of' operation.
  final pulumi.Input<List<dynamic>?>? allOf,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria'.
  required final pulumi.Input<String> odataType,
}) {
  /// Typed view of [allOf].
  pulumi.Output<
    List<MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion>?
  >?
  get allOfValue =>
      allOf?.toOutput().apply<
        List<MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion
                  >(
                    items,
                    MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allOf': ?allOf, 'odataType': odataType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'criterionType' wire property.
sealed class MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion item => item,
    DynamicMetricCriteria item =>
      MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsDynamicMetricCriteria(
        item,
      ),
    MetricCriteria item =>
      MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsMetricCriteria(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['criterionType']) {
    'DynamicThresholdCriterion' =>
      MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsDynamicMetricCriteria(
        DynamicMetricCriteria.fromMap(map),
      ),
    'StaticThresholdCriterion' =>
      MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsMetricCriteria(
        MetricCriteria.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion discriminator',
    ),
  };
}

final class const MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsDynamicMetricCriteria(
  final DynamicMetricCriteria value,
) extends MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'criterionType': 'DynamicThresholdCriterion',
    ...value.toMap(),
  };
}

final class const MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnionAsMetricCriteria(
  final MetricCriteria value,
) extends MetricAlertMultipleResourceMultipleMetricCriteriaAllOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'criterionType': 'StaticThresholdCriterion',
    ...value.toMap(),
  };
}
