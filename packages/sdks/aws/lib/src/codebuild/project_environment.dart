// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_environment_docker_server.dart';
import 'project_environment_environment_variable.dart';
import 'project_environment_fleet.dart';
import 'project_environment_registry_credential.dart';

class const ProjectEnvironment({
  /// ARN of the S3 bucket, path prefix and object key that contains the PEM-encoded certificate.
  final pulumi.Input<String?>? certificate,

  /// Information about the compute resources the build project will use. Valid values:
  /// `BUILD_GENERAL1_SMALL`, `BUILD_GENERAL1_MEDIUM`, `BUILD_GENERAL1_LARGE`, `BUILD_GENERAL1_XLARGE`, `BUILD_GENERAL1_2XLARGE`, `BUILD_LAMBDA_1GB`,
  /// `BUILD_LAMBDA_2GB`, `BUILD_LAMBDA_4GB`, `BUILD_LAMBDA_8GB`, `BUILD_LAMBDA_10GB`. For additional information, see
  /// the [CodeBuild User Guide](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html).
  required final pulumi.Input<String> computeType,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectEnvironmentDockerServer?>? dockerServer,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<ProjectEnvironmentEnvironmentVariable>?>?
  environmentVariables,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectEnvironmentFleet?>? fleet,

  /// Host operating system kernel used for on-demand builds in the build project. This setting
  /// controls the kernel of the underlying build host. It does not change the build environment operating system, which is
  /// determined by the image you specify. Valid values: `LINUX_KERNEL_4` (runs on an Amazon Linux 2 host, kernel 4.x),
  /// `LINUX_KERNEL_6` (runs on an Amazon Linux 2023 host, kernel 6.x), `LINUX_KERNEL_LATEST` (runs on the latest supported
  /// host kernel). Applies to the `LINUX_CONTAINER`, `ARM_CONTAINER`, `LINUX_EC2`, and `ARM_EC2` environment types; not
  /// applicable to Windows, Lambda, or Mac environment types. If not specified, CodeBuild selects a default.
  final pulumi.Input<String?>? hostKernel,

  /// Docker image to use for this build project. Valid values
  /// include [Docker images provided by CodeBuild](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-available.html) (
  /// e.g `aws/codebuild/amazonlinux2-x86_64-standard:4.0`), [Docker Hub images](https://hub.docker.com/) (e.g.,
  /// `pulumi/pulumi:latest`), and full Docker repository URIs such as those for ECR (e.g.,
  /// `137112412989.dkr.ecr.us-west-2.amazonaws.com/amazonlinux:latest`).
  required final pulumi.Input<String> image,

  /// Type of credentials AWS CodeBuild uses to pull images in your build. Valid
  /// values: `CODEBUILD`, `SERVICE_ROLE`. When you use a cross-account or private registry image, you must use SERVICE_ROLE
  /// credentials. When you use an AWS CodeBuild curated image, you must use CodeBuild credentials. Defaults to `CODEBUILD`.
  final pulumi.Input<String?>? imagePullCredentialsType,

  /// Whether to enable running the Docker daemon inside a Docker container. Defaults to
  /// `false`.
  final pulumi.Input<bool?>? privilegedMode,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectEnvironmentRegistryCredential?>? registryCredential,

  /// Type of build environment to use for related builds. Valid values: `WINDOWS_CONTAINER` (deprecated), `LINUX_CONTAINER`,
  /// `LINUX_GPU_CONTAINER`, `ARM_CONTAINER`, `WINDOWS_SERVER_2019_CONTAINER`, `WINDOWS_SERVER_2022_CONTAINER`,
  /// `LINUX_LAMBDA_CONTAINER`, `ARM_LAMBDA_CONTAINER`, `LINUX_EC2`, `ARM_EC2`, `WINDOWS_EC2`, `MAC_ARM`. For additional information, see
  /// the [CodeBuild User Guide](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'computeType': computeType,
      'dockerServer':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironmentDockerServer,
            Map<String, dynamic>
          >(dockerServer, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectEnvironmentEnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectEnvironmentEnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fleet':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironmentFleet,
            Map<String, dynamic>
          >(fleet, (value) => value.toMap()),
      'hostKernel': ?hostKernel,
      'image': image,
      'imagePullCredentialsType': ?imagePullCredentialsType,
      'privilegedMode': ?privilegedMode,
      'registryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironmentRegistryCredential,
            Map<String, dynamic>
          >(registryCredential, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      dockerServer: pulumi.decodeOptionalObjectInput(
        map['dockerServer'],
        ProjectEnvironmentDockerServer.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectEnvironmentEnvironmentVariable.fromMap,
        ),
      ),
      fleet: pulumi.decodeOptionalObjectInput(
        map['fleet'],
        ProjectEnvironmentFleet.fromMap,
      ),
      hostKernel: pulumi.decodeOptionalInput(
        map['hostKernel'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imagePullCredentialsType: pulumi.decodeOptionalInput(
        map['imagePullCredentialsType'],
        pulumi.decodeString,
      ),
      privilegedMode: pulumi.decodeOptionalInput(
        map['privilegedMode'],
        pulumi.decodeBool,
      ),
      registryCredential: pulumi.decodeOptionalObjectInput(
        map['registryCredential'],
        ProjectEnvironmentRegistryCredential.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
