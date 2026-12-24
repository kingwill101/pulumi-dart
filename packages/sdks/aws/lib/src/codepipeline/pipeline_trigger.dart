// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_trigger_git_configuration.dart';

class const PipelineTrigger({
  /// Provides the filter criteria and the source stage for the repository event that starts the pipeline. For more information, refer to the [AWS documentation](https://docs.aws.amazon.com/codepipeline/latest/userguide/pipelines-filter.html). A `gitConfiguration` block is documented below.
  required final pulumi.Input<PipelineTriggerGitConfiguration> gitConfiguration,

  /// The source provider for the event. Possible value is `CodeStarSourceConnection`.
  required final pulumi.Input<String> providerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitConfiguration':
          pulumi.Input.mapInputValue<
            PipelineTriggerGitConfiguration,
            Map<String, dynamic>
          >(gitConfiguration, (value) => value.toMap()),
      'providerType': providerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitConfiguration: pulumi.decodeObjectInput(
        map['gitConfiguration'],
        PipelineTriggerGitConfiguration.fromMap,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
    );
  }
}
