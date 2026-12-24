// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_definition_eks_properties_pod_properties_volume_empty_dir.dart';
import 'job_definition_eks_properties_pod_properties_volume_host_path.dart';
import 'job_definition_eks_properties_pod_properties_volume_secret.dart';

class const JobDefinitionEksPropertiesPodPropertiesVolume({
  /// Empty directory to mount on the pod. See `emptyDir` below.
  final pulumi.Input<JobDefinitionEksPropertiesPodPropertiesVolumeEmptyDir?>?
  emptyDir,

  /// Path on the host that's mounted to the pod. See `hostPath` below.
  final pulumi.Input<JobDefinitionEksPropertiesPodPropertiesVolumeHostPath?>?
  hostPath,

  /// Name of the volume. The name must be allowed as a DNS subdomain name.
  final pulumi.Input<String?>? name,

  /// Secret to mount as a volume. See `secret` below.
  final pulumi.Input<JobDefinitionEksPropertiesPodPropertiesVolumeSecret?>?
  secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksPropertiesPodPropertiesVolumeEmptyDir,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'hostPath':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksPropertiesPodPropertiesVolumeHostPath,
            Map<String, dynamic>
          >(hostPath, (value) => value.toMap()),
      'name': ?name,
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksPropertiesPodPropertiesVolumeSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        JobDefinitionEksPropertiesPodPropertiesVolumeEmptyDir.fromMap,
      ),
      hostPath: pulumi.decodeOptionalObjectInput(
        map['hostPath'],
        JobDefinitionEksPropertiesPodPropertiesVolumeHostPath.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        JobDefinitionEksPropertiesPodPropertiesVolumeSecret.fromMap,
      ),
    );
  }
}
