// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_package_resource_apt.dart';
import 'ospolicy_resource_package_resource_deb.dart';
import 'ospolicy_resource_package_resource_desired_state.dart';
import 'ospolicy_resource_package_resource_goo_get.dart';
import 'ospolicy_resource_package_resource_msi.dart';
import 'ospolicy_resource_package_resource_rpm.dart';
import 'ospolicy_resource_package_resource_yum.dart';
import 'ospolicy_resource_package_resource_zypper.dart';

/// A resource that manages a system package.
class const OSPolicyResourcePackageResource({
  /// A package managed by Apt.
  final pulumi.Input<OSPolicyResourcePackageResourceAPT?>? apt,

  /// A deb package file.
  final pulumi.Input<OSPolicyResourcePackageResourceDeb?>? deb,

  /// The desired state the agent should maintain for this package.
  required final pulumi.Input<OSPolicyResourcePackageResourceDesiredState>
  desiredState,

  /// A package managed by GooGet.
  final pulumi.Input<OSPolicyResourcePackageResourceGooGet?>? googet,

  /// An MSI package.
  final pulumi.Input<OSPolicyResourcePackageResourceMSI?>? msi,

  /// An rpm package file.
  final pulumi.Input<OSPolicyResourcePackageResourceRPM?>? rpm,

  /// A package managed by YUM.
  final pulumi.Input<OSPolicyResourcePackageResourceYUM?>? yum,

  /// A package managed by Zypper.
  final pulumi.Input<OSPolicyResourcePackageResourceZypper?>? zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceAPT,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceDeb,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceDesiredState,
            String
          >(desiredState, (value) => value.wireValue),
      'googet':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceGooGet,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceMSI,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceRPM,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceYUM,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceZypper,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OSPolicyResourcePackageResourceAPT.fromMap,
      ),
      deb: pulumi.decodeOptionalObjectInput(
        map['deb'],
        OSPolicyResourcePackageResourceDeb.fromMap,
      ),
      desiredState: pulumi.decodeEnumInput(
        map['desiredState'],
        OSPolicyResourcePackageResourceDesiredState.fromValue,
      ),
      googet: pulumi.decodeOptionalObjectInput(
        map['googet'],
        OSPolicyResourcePackageResourceGooGet.fromMap,
      ),
      msi: pulumi.decodeOptionalObjectInput(
        map['msi'],
        OSPolicyResourcePackageResourceMSI.fromMap,
      ),
      rpm: pulumi.decodeOptionalObjectInput(
        map['rpm'],
        OSPolicyResourcePackageResourceRPM.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OSPolicyResourcePackageResourceYUM.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OSPolicyResourcePackageResourceZypper.fromMap,
      ),
    );
  }
}
