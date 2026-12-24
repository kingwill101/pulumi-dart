import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_metric_criteria_response.dart';
import 'metric_criteria_response.dart';

/// Specifies the metric alert criteria for multiple resource that has multiple metric criteria.
class const MetricAlertMultipleResourceMultipleMetricCriteriaResponse({
  /// the list of multiple metric criteria for this 'all of' operation.
  final pulumi.Input<List<dynamic>?>? allOf,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria'.
  required final pulumi.Input<String> odataType,
}) {
  /// Typed view of [allOf].
  pulumi.Output<
    List<MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion>?
  >?
  get allOfValue =>
      allOf?.toOutput().apply<
        List<
          MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
                  >(
                    items,
                    MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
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
sealed class MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion item =>
      item,
    DynamicMetricCriteriaResponse item =>
      MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsDynamicMetricCriteriaResponse(
        item,
      ),
    MetricCriteriaResponse item =>
      MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsMetricCriteriaResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['criterionType']) {
    'DynamicThresholdCriterion' =>
      MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsDynamicMetricCriteriaResponse(
        DynamicMetricCriteriaResponse.fromMap(map),
      ),
    'StaticThresholdCriterion' =>
      MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsMetricCriteriaResponse(
        MetricCriteriaResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion discriminator',
    ),
  };
}

final class const MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsDynamicMetricCriteriaResponse(
  final DynamicMetricCriteriaResponse value,
) extends MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'criterionType': 'DynamicThresholdCriterion',
    ...value.toMap(),
  };
}

final class const MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnionAsMetricCriteriaResponse(
  final MetricCriteriaResponse value,
) extends MetricAlertMultipleResourceMultipleMetricCriteriaResponseAllOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'criterionType': 'StaticThresholdCriterion',
    ...value.toMap(),
  };
}
