// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_exec_resource_response.dart';
import 'ospolicy_resource_file_resource_response.dart';
import 'ospolicy_resource_package_resource_response.dart';
import 'ospolicy_resource_repository_resource_response.dart';

/// An OS policy resource is used to define the desired state configuration and provides a specific functionality like installing/removing packages, executing a script etc. The system ensures that resources are always in their desired state by taking necessary actions if they have drifted from their desired state.
class const OSPolicyResourceResponse({
  /// Exec resource
  required final pulumi.Input<OSPolicyResourceExecResourceResponse> exec,

  /// File resource
  required final pulumi.Input<OSPolicyResourceFileResourceResponse> file,

  /// Package resource
  required final pulumi.Input<OSPolicyResourcePackageResourceResponse> pkg,

  /// Package repository resource
  required final pulumi.Input<OSPolicyResourceRepositoryResourceResponse>
  repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          pulumi.Input.mapInputValue<
            OSPolicyResourceExecResourceResponse,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'file':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResourceResponse,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'pkg':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceResponse,
            Map<String, dynamic>
          >(pkg, (value) => value.toMap()),
      'repository':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceResponse,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeObjectInput(
        map['exec'],
        OSPolicyResourceExecResourceResponse.fromMap,
      ),
      file: pulumi.decodeObjectInput(
        map['file'],
        OSPolicyResourceFileResourceResponse.fromMap,
      ),
      pkg: pulumi.decodeObjectInput(
        map['pkg'],
        OSPolicyResourcePackageResourceResponse.fromMap,
      ),
      repository: pulumi.decodeObjectInput(
        map['repository'],
        OSPolicyResourceRepositoryResourceResponse.fromMap,
      ),
    );
  }
}
