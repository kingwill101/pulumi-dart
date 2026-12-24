// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an SDK harness container for executing Dataflow pipelines.
class const SdkHarnessContainerImage({
  /// The set of capabilities enumerated in the above Environment proto. See also [beam_runner_api.proto](https://github.com/apache/beam/blob/master/model/pipeline/src/main/proto/org/apache/beam/model/pipeline/v1/beam_runner_api.proto)
  final pulumi.Input<List<String>?>? capabilities,

  /// A docker container image that resides in Google Container Registry.
  final pulumi.Input<String?>? containerImage,

  /// Environment ID for the Beam runner API proto Environment that corresponds to the current SDK Harness.
  final pulumi.Input<String?>? environmentId,

  /// If true, recommends the Dataflow service to use only one core per SDK container instance with this image. If false (or unset) recommends using more than one core per SDK container instance with this image for efficiency. Note that Dataflow service may choose to override this property if needed.
  final pulumi.Input<bool?>? useSingleCorePerContainer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'containerImage': ?containerImage,
      'environmentId': ?environmentId,
      'useSingleCorePerContainer': ?useSingleCorePerContainer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      useSingleCorePerContainer: pulumi.decodeOptionalInput(
        map['useSingleCorePerContainer'],
        pulumi.decodeBool,
      ),
    );
  }
}
