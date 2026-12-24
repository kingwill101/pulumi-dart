// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvms_image_code_artifact.dart';
import 'microvms_image_cpu_configuration.dart';
import 'microvms_image_timeouts.dart';

/// {@template pulumi_lambda_microvms_image_microvms_image_args_doc}
/// The set of arguments for MicrovmsImage.
/// {@endtemplate}
/// {@macro pulumi_lambda_microvms_image_microvms_image_args_doc}
class const MicrovmsImageArgs({
  /// List of additional OS capabilities granted to the MicroVM runtime environment. Valid values: `ALL`.
  final pulumi.Input<List<String>?>? additionalOsCapabilities,

  /// ARN of the base MicroVM image. AWS-managed base images use ARNs of the form `arn:aws:lambda:&lt;region&gt;:aws:microvm-image:al2023-1`.
  required final pulumi.Input<String> baseImageArn,

  /// Major version number of the base MicroVM image to use (e.g., `1`). If omitted, the service selects a version.
  final pulumi.Input<String?>? baseImageVersion,

  /// ARN of the IAM role used to build the image. The role must be assumable by `lambda.amazonaws.com` and have access to the code artifact.
  required final pulumi.Input<String> buildRoleArn,

  /// Code artifact containing the application code and metadata for the image. See below.
  required final pulumi.Input<MicrovmsImageCodeArtifact> codeArtifact,

  /// CPU configuration for the MicroVM. See `cpuConfiguration` Block below.
  final pulumi.Input<List<MicrovmsImageCpuConfiguration>?>? cpuConfigurations,

  /// Description of the MicroVM image.
  final pulumi.Input<String?>? description,

  /// List of egress network connectors available to the MicroVM at runtime. Defaults to `["INTERNET_EGRESS"]`.
  final pulumi.Input<List<String>?>? egressNetworkConnectors,

  /// Map of environment variables set in the MicroVM runtime environment.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Name of the MicroVM image. Changing this value creates a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<MicrovmsImageTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOsCapabilities': ?additionalOsCapabilities,
      'baseImageArn': baseImageArn,
      'baseImageVersion': ?baseImageVersion,
      'buildRoleArn': buildRoleArn,
      'codeArtifact':
          pulumi.Input.mapInputValue<
            MicrovmsImageCodeArtifact,
            Map<String, dynamic>
          >(codeArtifact, (value) => value.toMap()),
      'cpuConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrovmsImageCpuConfiguration>,
            List<Map<String, dynamic>>
          >(
            cpuConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  MicrovmsImageCpuConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'egressNetworkConnectors': ?egressNetworkConnectors,
      'environmentVariables': ?environmentVariables,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmsImageTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOsCapabilities: pulumi.decodeOptionalInput(
        map['additionalOsCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseImageArn: pulumi.decodeInput(
        map['baseImageArn'],
        pulumi.decodeString,
      ),
      baseImageVersion: pulumi.decodeOptionalInput(
        map['baseImageVersion'],
        pulumi.decodeString,
      ),
      buildRoleArn: pulumi.decodeInput(
        map['buildRoleArn'],
        pulumi.decodeString,
      ),
      codeArtifact: pulumi.decodeObjectInput(
        map['codeArtifact'],
        MicrovmsImageCodeArtifact.fromMap,
      ),
      cpuConfigurations: pulumi.decodeOptionalInput(
        map['cpuConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          MicrovmsImageCpuConfiguration.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      egressNetworkConnectors: pulumi.decodeOptionalInput(
        map['egressNetworkConnectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MicrovmsImageTimeouts.fromMap,
      ),
    );
  }
}
