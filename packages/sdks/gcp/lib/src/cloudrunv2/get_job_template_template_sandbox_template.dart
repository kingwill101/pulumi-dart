// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_sandbox_template_env.dart';
import 'get_job_template_template_sandbox_template_volume_mount.dart';

class const GetJobTemplateTemplateSandboxTemplate({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided.
  required final pulumi.Input<List<String>> args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided.
  required final pulumi.Input<List<String>> commands,

  /// List of environment variables to set in the sandbox.
  required final pulumi.Input<List<GetJobTemplateTemplateSandboxTemplateEnv>>
  envs,

  /// Name of the container image in Dockerhub or Artifact Registry. If the host is not provided, Dockerhub is assumed.
  required final pulumi.Input<String> image,

  /// The name of the Cloud Run v2 Job.
  required final pulumi.Input<String> name,

  /// Volume to mount into the container's filesystem.
  required final pulumi.Input<
    List<GetJobTemplateTemplateSandboxTemplateVolumeMount>
  >
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateSandboxTemplateEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateSandboxTemplateEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'name': name,
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateSandboxTemplateVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateSandboxTemplateVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workingDir': workingDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateSandboxTemplateEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateSandboxTemplateVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
