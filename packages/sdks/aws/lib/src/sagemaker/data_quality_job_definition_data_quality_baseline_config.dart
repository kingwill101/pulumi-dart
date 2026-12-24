// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_job_definition_data_quality_baseline_config_constraints_resource.dart';
import 'data_quality_job_definition_data_quality_baseline_config_statistics_resource.dart';

class const DataQualityJobDefinitionDataQualityBaselineConfig({
  /// The constraints resource for a monitoring job. Fields are documented below.
  final pulumi.Input<
    DataQualityJobDefinitionDataQualityBaselineConfigConstraintsResource?
  >?
  constraintsResource,

  /// The statistics resource for a monitoring job. Fields are documented below.
  final pulumi.Input<
    DataQualityJobDefinitionDataQualityBaselineConfigStatisticsResource?
  >?
  statisticsResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraintsResource':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityJobDefinitionDataQualityBaselineConfigConstraintsResource,
            Map<String, dynamic>
          >(constraintsResource, (value) => value.toMap()),
      'statisticsResource':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityJobDefinitionDataQualityBaselineConfigStatisticsResource,
            Map<String, dynamic>
          >(statisticsResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraintsResource: pulumi.decodeOptionalObjectInput(
        map['constraintsResource'],
        DataQualityJobDefinitionDataQualityBaselineConfigConstraintsResource
            .fromMap,
      ),
      statisticsResource: pulumi.decodeOptionalObjectInput(
        map['statisticsResource'],
        DataQualityJobDefinitionDataQualityBaselineConfigStatisticsResource
            .fromMap,
      ),
    );
  }
}
