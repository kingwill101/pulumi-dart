// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_apt.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_deb.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_googet.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_msi.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_rpm.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_yum.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_pkg_zypper.dart';

class const V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkg({
  /// A package managed by APT.
  /// - install: `apt-get update && apt-get -y install [name]`
  /// - remove: `apt-get -y remove [name]`
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgApt?
  >?
  apt,

  /// A deb package file. dpkg packages only support INSTALLED state.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgDeb?
  >?
  deb,

  /// The desired state the agent should maintain for this package.
  /// Possible values are: `INSTALLED`, `REMOVED`.
  required final pulumi.Input<String> desiredState,

  /// A package managed by GooGet.
  /// - install: `googet -noconfirm install package`
  /// - remove: `googet -noconfirm remove package`
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgGooget?
  >?
  googet,

  /// An MSI package. MSI packages only support INSTALLED state.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgMsi?
  >?
  msi,

  /// An RPM package file. RPM packages only support INSTALLED state.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgRpm?
  >?
  rpm,

  /// A package managed by YUM.
  /// - install: `yum -y install package`
  /// - remove: `yum -y remove package`
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgYum?
  >?
  yum,

  /// A package managed by Zypper.
  /// - install: `zypper -y install package`
  /// - remove: `zypper -y rm package`
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgZypper?
  >?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgApt,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgDeb,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState': desiredState,
      'googet':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgGooget,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgMsi,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgRpm,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgYum,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgZypper,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgApt
            .fromMap,
      ),
      deb: pulumi.decodeOptionalObjectInput(
        map['deb'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgDeb
            .fromMap,
      ),
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      googet: pulumi.decodeOptionalObjectInput(
        map['googet'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgGooget
            .fromMap,
      ),
      msi: pulumi.decodeOptionalObjectInput(
        map['msi'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgMsi
            .fromMap,
      ),
      rpm: pulumi.decodeOptionalObjectInput(
        map['rpm'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgRpm
            .fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgYum
            .fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourcePkgZypper
            .fromMap,
      ),
    );
  }
}
