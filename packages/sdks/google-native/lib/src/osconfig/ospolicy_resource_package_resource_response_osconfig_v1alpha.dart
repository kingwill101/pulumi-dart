// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_package_resource_aptresponse_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_deb_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_goo_get_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_msiresponse_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_rpmresponse_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_yumresponse_osconfig_v1alpha.dart';
import 'ospolicy_resource_package_resource_zypper_response_osconfig_v1alpha.dart';

/// A resource that manages a system package.
class const OSPolicyResourcePackageResourceResponseOsconfigV1alpha({
  /// A package managed by Apt.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceAPTResponseOsconfigV1alpha
  >
  apt,

  /// A deb package file.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceDebResponseOsconfigV1alpha
  >
  deb,

  /// The desired state the agent should maintain for this package.
  required final pulumi.Input<String> desiredState,

  /// A package managed by GooGet.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceGooGetResponseOsconfigV1alpha
  >
  googet,

  /// An MSI package.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceMSIResponseOsconfigV1alpha
  >
  msi,

  /// An rpm package file.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceRPMResponseOsconfigV1alpha
  >
  rpm,

  /// A package managed by YUM.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceYUMResponseOsconfigV1alpha
  >
  yum,

  /// A package managed by Zypper.
  required final pulumi.Input<
    OSPolicyResourcePackageResourceZypperResponseOsconfigV1alpha
  >
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceAPTResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceDebResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState': desiredState,
      'googet':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceGooGetResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceMSIResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceRPMResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceYUMResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceZypperResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(
        map['apt'],
        OSPolicyResourcePackageResourceAPTResponseOsconfigV1alpha.fromMap,
      ),
      deb: pulumi.decodeObjectInput(
        map['deb'],
        OSPolicyResourcePackageResourceDebResponseOsconfigV1alpha.fromMap,
      ),
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      googet: pulumi.decodeObjectInput(
        map['googet'],
        OSPolicyResourcePackageResourceGooGetResponseOsconfigV1alpha.fromMap,
      ),
      msi: pulumi.decodeObjectInput(
        map['msi'],
        OSPolicyResourcePackageResourceMSIResponseOsconfigV1alpha.fromMap,
      ),
      rpm: pulumi.decodeObjectInput(
        map['rpm'],
        OSPolicyResourcePackageResourceRPMResponseOsconfigV1alpha.fromMap,
      ),
      yum: pulumi.decodeObjectInput(
        map['yum'],
        OSPolicyResourcePackageResourceYUMResponseOsconfigV1alpha.fromMap,
      ),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        OSPolicyResourcePackageResourceZypperResponseOsconfigV1alpha.fromMap,
      ),
    );
  }
}
