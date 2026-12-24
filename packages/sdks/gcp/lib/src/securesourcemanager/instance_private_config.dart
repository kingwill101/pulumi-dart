// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_private_config_custom_host_config.dart';

class const InstancePrivateConfig({
  /// CA pool resource, resource must in the format of `projects/{project}/locations/{location}/caPools/{ca_pool}`.
  final pulumi.Input<String?>? caPool,

  /// Custom host configuration for the instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePrivateConfigCustomHostConfig?>? customHostConfig,

  /// (Output)
  /// Service Attachment for HTTP, resource is in the format of `projects/{project}/regions/{region}/serviceAttachments/{service_attachment}`.
  final pulumi.Input<String?>? httpServiceAttachment,

  /// 'Indicate if it's private instance.'
  required final pulumi.Input<bool> isPrivate,

  /// Optional. Additional allowed projects for setting up PSC connections.
  /// Instance host project is automatically allowed and does not need to be included in this list.
  final pulumi.Input<List<String>?>? pscAllowedProjects,

  /// (Output)
  /// Service Attachment for SSH, resource is in the format of `projects/{project}/regions/{region}/serviceAttachments/{service_attachment}`.
  final pulumi.Input<String?>? sshServiceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caPool': ?caPool,
      'customHostConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePrivateConfigCustomHostConfig,
            Map<String, dynamic>
          >(customHostConfig, (value) => value.toMap()),
      'httpServiceAttachment': ?httpServiceAttachment,
      'isPrivate': isPrivate,
      'pscAllowedProjects': ?pscAllowedProjects,
      'sshServiceAttachment': ?sshServiceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caPool: pulumi.decodeOptionalInput(map['caPool'], pulumi.decodeString),
      customHostConfig: pulumi.decodeOptionalObjectInput(
        map['customHostConfig'],
        InstancePrivateConfigCustomHostConfig.fromMap,
      ),
      httpServiceAttachment: pulumi.decodeOptionalInput(
        map['httpServiceAttachment'],
        pulumi.decodeString,
      ),
      isPrivate: pulumi.decodeInput(map['isPrivate'], pulumi.decodeBool),
      pscAllowedProjects: pulumi.decodeOptionalInput(
        map['pscAllowedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshServiceAttachment: pulumi.decodeOptionalInput(
        map['sshServiceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
