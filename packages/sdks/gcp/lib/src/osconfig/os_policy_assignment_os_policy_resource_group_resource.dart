// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_exec.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_file.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_repository.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResource({
  /// Exec resource Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourceExec?>?
  exec,

  /// File resource Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourceFile?>?
  file,

  /// The id of the resource with the following restrictions:
  ///
  /// *   Must contain only lowercase letters, numbers, and hyphens.
  /// *   Must start with a letter.
  /// *   Must be between 1-63 characters.
  /// *   Must end with a number or a letter.
  /// *   Must be unique within the OS policy.
  required final pulumi.Input<String> id,

  /// Package resource Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkg?>? pkg,

  /// Package repository resource Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceRepository?
  >?
  repository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceExec,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'id': id,
      'pkg':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkg,
            Map<String, dynamic>
          >(pkg, (value) => value.toMap()),
      'repository':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceRepository,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceExec.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceFile.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pkg: pulumi.decodeOptionalObjectInput(
        map['pkg'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkg.fromMap,
      ),
      repository: pulumi.decodeOptionalObjectInput(
        map['repository'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceRepository.fromMap,
      ),
    );
  }
}
