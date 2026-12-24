// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_exec_resource_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_file_resource_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_response_osconfig_v1alpha.dart';

/// An OS policy resource is used to define the desired state configuration and provides a specific functionality like installing/removing packages, executing a script etc. The system ensures that resources are always in their desired state by taking necessary actions if they have drifted from their desired state.
class const OSPolicyResourceResponseOsconfigV1alpha({
  /// Exec resource
  required final pulumi.Input<
    OSPolicyResourceExecResourceResponseOsconfigV1alpha
  >
  exec,

  /// File resource
  required final pulumi.Input<
    OSPolicyResourceFileResourceResponseOsconfigV1alpha
  >
  file,

  /// Package resource
  required final pulumi.Input<
    OSPolicyResourcePackageResourceResponseOsconfigV1alpha
  >
  pkg,

  /// Package repository resource
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceResponseOsconfigV1alpha
  >
  repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          pulumi.Input.mapInputValue<
            OSPolicyResourceExecResourceResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'file':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResourceResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'pkg':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(pkg, (value) => value.toMap()),
      'repository':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeObjectInput(
        map['exec'],
        OSPolicyResourceExecResourceResponseOsconfigV1alpha.fromMap,
      ),
      file: pulumi.decodeObjectInput(
        map['file'],
        OSPolicyResourceFileResourceResponseOsconfigV1alpha.fromMap,
      ),
      pkg: pulumi.decodeObjectInput(
        map['pkg'],
        OSPolicyResourcePackageResourceResponseOsconfigV1alpha.fromMap,
      ),
      repository: pulumi.decodeObjectInput(
        map['repository'],
        OSPolicyResourceRepositoryResourceResponseOsconfigV1alpha.fromMap,
      ),
    );
  }
}
