// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Docker container.
class const ContainerResponseWorkstationsV1beta({
  /// Optional. Arguments passed to the entrypoint.
  required final pulumi.Input<List<String>> args,

  /// Optional. If set, overrides the default ENTRYPOINT specified by the image.
  required final pulumi.Input<List<String>> command,

  /// Optional. Environment variables passed to the container's entrypoint.
  required final pulumi.Input<Map<String, String>> env,

  /// Optional. A Docker container image that defines a custom environment. Cloud Workstations provides a number of [preconfigured images](https://cloud.google.com/workstations/docs/preconfigured-base-images), but you can create your own [custom container images](https://cloud.google.com/workstations/docs/custom-container-images). If using a private image, the `host.gceInstance.serviceAccount` field must be specified in the workstation configuration. If using a custom container image, the service account must have [Artifact Registry Reader](https://cloud.google.com/artifact-registry/docs/access-control#roles) permission to pull the specified image. Otherwise, the image must be publicly accessible.
  required final pulumi.Input<String> image,

  /// Optional. If set, overrides the USER specified in the image with the given uid.
  required final pulumi.Input<int> runAsUser,

  /// Optional. If set, overrides the default DIR specified by the image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'command': command,
      'env': env,
      'image': image,
      'runAsUser': runAsUser,
      'workingDir': workingDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      runAsUser: pulumi.decodeInput(map['runAsUser'], pulumi.decodeInt),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
