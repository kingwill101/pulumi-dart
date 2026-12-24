// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_sandboxes_template_env.dart';
import 'job_template_template_sandboxes_template_volume_mount.dart';

class const JobTemplateTemplateSandboxesTemplate({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided.
  final pulumi.Input<List<String>?>? args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided.
  final pulumi.Input<List<String>?>? commands,

  /// List of environment variables to set in the sandbox.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateSandboxesTemplateEnv>?>? envs,

  /// Name of the container image in Dockerhub or Artifact Registry. If the host is not provided, Dockerhub is assumed.
  required final pulumi.Input<String> image,

  /// Name of the sandbox specified as a DNS_LABEL (RFC 1123).
  required final pulumi.Input<String> name,

  /// Volume to mount into the container's filesystem.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateSandboxesTemplateVolumeMount>?>?
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  final pulumi.Input<String?>? workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateSandboxesTemplateEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateSandboxesTemplateEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'name': name,
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateSandboxesTemplateVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateSandboxesTemplateVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workingDir': ?workingDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateSandboxesTemplateEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateSandboxesTemplateVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeOptionalInput(
        map['workingDir'],
        pulumi.decodeString,
      ),
    );
  }
}
