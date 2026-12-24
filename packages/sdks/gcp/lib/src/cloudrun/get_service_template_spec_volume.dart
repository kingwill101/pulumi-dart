// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_volume_csi.dart';
import 'get_service_template_spec_volume_empty_dir.dart';
import 'get_service_template_spec_volume_nf.dart';
import 'get_service_template_spec_volume_secret.dart';

class const GetServiceTemplateSpecVolume({
  /// A filesystem specified by the Container Storage Interface (CSI).
  required final pulumi.Input<List<GetServiceTemplateSpecVolumeCsi>> csis,

  /// Ephemeral storage which can be backed by real disks (HD, SSD), network storage or memory (i.e. tmpfs). For now only in memory (tmpfs) is supported. It is ephemeral in the sense that when the sandbox is taken down, the data is destroyed with it (it does not persist across sandbox runs).
  required final pulumi.Input<List<GetServiceTemplateSpecVolumeEmptyDir>>
  emptyDirs,

  /// Name must be unique within a Google Cloud project and region.
  /// Is required when creating resources. Name is primarily intended
  /// for creation idempotence and configuration definition. Cannot be updated.
  /// More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  required final pulumi.Input<String> name,

  /// A filesystem backed by a Network File System share. This filesystem requires the
  /// run.googleapis.com/execution-environment annotation to be unset or set to "gen2"
  required final pulumi.Input<List<GetServiceTemplateSpecVolumeNf>> nfs,

  /// The secret's value will be presented as the content of a file whose
  /// name is defined in the item path. If no items are defined, the name of
  /// the file is the secret_name.
  required final pulumi.Input<List<GetServiceTemplateSpecVolumeSecret>> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csis':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecVolumeCsi>,
            List<Map<String, dynamic>>
          >(
            csis,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecVolumeCsi,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emptyDirs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecVolumeEmptyDir>,
            List<Map<String, dynamic>>
          >(
            emptyDirs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecVolumeEmptyDir,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nfs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecVolumeNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecVolumeNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecVolumeSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecVolumeSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csis: pulumi.decodeInput(
        map['csis'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecVolumeCsi.fromMap,
        ),
      ),
      emptyDirs: pulumi.decodeInput(
        map['emptyDirs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecVolumeEmptyDir.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecVolumeNf.fromMap,
        ),
      ),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecVolumeSecret.fromMap,
        ),
      ),
    );
  }
}
