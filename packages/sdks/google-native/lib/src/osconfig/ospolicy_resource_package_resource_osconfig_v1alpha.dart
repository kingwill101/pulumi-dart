// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_package_resource_aptosconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_deb_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_desired_state_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_goo_get_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_msiosconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_rpmosconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_yumosconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_zypper_osconfig_v1alpha.dart';

/// A resource that manages a system package.
class const OSPolicyResourcePackageResourceOsconfigV1alpha({
  /// A package managed by Apt.
  final pulumi.Input<OSPolicyResourcePackageResourceAPTOsconfigV1alpha?>? apt,

  /// A deb package file.
  final pulumi.Input<OSPolicyResourcePackageResourceDebOsconfigV1alpha?>? deb,

  /// The desired state the agent should maintain for this package.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha
  >
  desiredState,

  /// A package managed by GooGet.
  final pulumi.Input<OSPolicyResourcePackageResourceGooGetOsconfigV1alpha?>?
  googet,

  /// An MSI package.
  final pulumi.Input<OSPolicyResourcePackageResourceMSIOsconfigV1alpha?>? msi,

  /// An rpm package file.
  final pulumi.Input<OSPolicyResourcePackageResourceRPMOsconfigV1alpha?>? rpm,

  /// A package managed by YUM.
  final pulumi.Input<OSPolicyResourcePackageResourceYUMOsconfigV1alpha?>? yum,

  /// A package managed by Zypper.
  final pulumi.Input<OSPolicyResourcePackageResourceZypperOsconfigV1alpha?>?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceAPTOsconfigV1alpha,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceDebOsconfigV1alpha,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha,
            String
          >(desiredState, (value) => value.wireValue),
      'googet':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceGooGetOsconfigV1alpha,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceMSIOsconfigV1alpha,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceRPMOsconfigV1alpha,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceYUMOsconfigV1alpha,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourcePackageResourceZypperOsconfigV1alpha,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OSPolicyResourcePackageResourceAPTOsconfigV1alpha.fromMap,
      ),
      deb: pulumi.decodeOptionalObjectInput(
        map['deb'],
        OSPolicyResourcePackageResourceDebOsconfigV1alpha.fromMap,
      ),
      desiredState: pulumi.decodeEnumInput(
        map['desiredState'],
        OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha.fromValue,
      ),
      googet: pulumi.decodeOptionalObjectInput(
        map['googet'],
        OSPolicyResourcePackageResourceGooGetOsconfigV1alpha.fromMap,
      ),
      msi: pulumi.decodeOptionalObjectInput(
        map['msi'],
        OSPolicyResourcePackageResourceMSIOsconfigV1alpha.fromMap,
      ),
      rpm: pulumi.decodeOptionalObjectInput(
        map['rpm'],
        OSPolicyResourcePackageResourceRPMOsconfigV1alpha.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OSPolicyResourcePackageResourceYUMOsconfigV1alpha.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OSPolicyResourcePackageResourceZypperOsconfigV1alpha.fromMap,
      ),
    );
  }
}
