// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_exec_resource_osconfig_v1alpha.dart';
import 'ospolicy_resource_file_resource_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_osconfig_v1alpha.dart';

/// An OS policy resource is used to define the desired state configuration and provides a specific functionality like installing/removing packages, executing a script etc. The system ensures that resources are always in their desired state by taking necessary actions if they have drifted from their desired state.
class const OSPolicyResourceOsconfigV1alpha({
  /// Exec resource
  final pulumi.Input<OSPolicyResourceExecResourceOsconfigV1alpha?>? exec,

  /// File resource
  final pulumi.Input<OSPolicyResourceFileResourceOsconfigV1alpha?>? file,

  /// The id of the resource with the following restrictions: * Must contain only lowercase letters, numbers, and hyphens. * Must start with a letter. * Must be between 1-63 characters. * Must end with a number or a letter. * Must be unique within the OS policy.
  required final pulumi.Input<String> id,

  /// Package resource
  final pulumi.Input<OSPolicyResourcePackageResourceOsconfigV1alpha?>? pkg,

  /// Package repository resource
  final pulumi.Input<OSPolicyResourceRepositoryResourceOsconfigV1alpha?>?
  repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceExecResourceOsconfigV1alpha,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceFileResourceOsconfigV1alpha,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'id': id,
      'pkg':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceOsconfigV1alpha,
            Map<String, dynamic>
          >(pkg, (value) => value.toMap()),
      'repository':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceOsconfigV1alpha,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        OSPolicyResourceExecResourceOsconfigV1alpha.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        OSPolicyResourceFileResourceOsconfigV1alpha.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pkg: pulumi.decodeOptionalObjectInput(
        map['pkg'],
        OSPolicyResourcePackageResourceOsconfigV1alpha.fromMap,
      ),
      repository: pulumi.decodeOptionalObjectInput(
        map['repository'],
        OSPolicyResourceRepositoryResourceOsconfigV1alpha.fromMap,
      ),
    );
  }
}
