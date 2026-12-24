// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_repository_apt.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_repository_goo.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_repository_yum.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_repository_zypper.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourceRepository({
  /// An Apt Repository. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryApt?
  >?
  apt,

  /// A Goo Repository. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryGoo?
  >?
  goo,

  /// A Yum Repository. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryYum?
  >?
  yum,

  /// A Zypper Repository. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryZypper?
  >?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryApt,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryGoo,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryYum,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryZypper,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryApt.fromMap,
      ),
      goo: pulumi.decodeOptionalObjectInput(
        map['goo'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryGoo.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryYum.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OsPolicyAssignmentOsPolicyResourceGroupResourceRepositoryZypper.fromMap,
      ),
    );
  }
}
