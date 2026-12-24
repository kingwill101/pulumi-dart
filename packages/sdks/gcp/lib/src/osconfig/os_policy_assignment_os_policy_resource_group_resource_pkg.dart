// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_pkg_apt.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_deb.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_googet.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_msi.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_rpm.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_yum.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_zypper.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourcePkg({
  /// A package managed by Apt. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgApt?>?
  apt,

  /// A deb package file. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDeb?>?
  deb,

  /// The desired state the agent should maintain for
  /// this package. Possible values are: `DESIRED_STATE_UNSPECIFIED`, `INSTALLED`,
  /// `REMOVED`.
  required final pulumi.Input<String> desiredState,

  /// A package managed by GooGet. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgGooget?>?
  googet,

  /// An MSI package. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsi?>?
  msi,

  /// An rpm package file. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpm?>?
  rpm,

  /// A package managed by YUM. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgYum?>?
  yum,

  /// A package managed by Zypper. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentOsPolicyResourceGroupResourcePkgZypper?>?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgApt,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDeb,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState': desiredState,
      'googet':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgGooget,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsi,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpm,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgYum,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgZypper,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgApt.fromMap,
      ),
      deb: pulumi.decodeOptionalObjectInput(
        map['deb'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDeb.fromMap,
      ),
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      googet: pulumi.decodeOptionalObjectInput(
        map['googet'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgGooget.fromMap,
      ),
      msi: pulumi.decodeOptionalObjectInput(
        map['msi'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsi.fromMap,
      ),
      rpm: pulumi.decodeOptionalObjectInput(
        map['rpm'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpm.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgYum.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgZypper.fromMap,
      ),
    );
  }
}
