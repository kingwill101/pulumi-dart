// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_job_definition_job_resources_cluster_config.dart';

class const DataQualityJobDefinitionJobResources({
  /// The configuration for the cluster resources used to run the processing job. Fields are documented below.
  required final pulumi.Input<DataQualityJobDefinitionJobResourcesClusterConfig>
  clusterConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterConfig':
          pulumi.Input.mapInputValue<
            DataQualityJobDefinitionJobResourcesClusterConfig,
            Map<String, dynamic>
          >(clusterConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterConfig: pulumi.decodeObjectInput(
        map['clusterConfig'],
        DataQualityJobDefinitionJobResourcesClusterConfig.fromMap,
      ),
    );
  }
}
