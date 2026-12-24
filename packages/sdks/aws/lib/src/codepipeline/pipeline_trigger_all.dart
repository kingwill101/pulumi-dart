// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_trigger_all_git_configuration.dart';

class const PipelineTriggerAll({
  /// Provides the filter criteria and the source stage for the repository event that starts the pipeline. For more information, refer to the [AWS documentation](https://docs.aws.amazon.com/codepipeline/latest/userguide/pipelines-filter.html). A `gitConfiguration` block is documented below.
  final pulumi.Input<List<PipelineTriggerAllGitConfiguration>?>?
  gitConfigurations,

  /// The source provider for the event. Possible value is `CodeStarSourceConnection`.
  final pulumi.Input<String?>? providerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAllGitConfiguration>,
            List<Map<String, dynamic>>
          >(
            gitConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAllGitConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providerType': ?providerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitConfigurations: pulumi.decodeOptionalInput(
        map['gitConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineTriggerAllGitConfiguration.fromMap,
        ),
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
    );
  }
}
