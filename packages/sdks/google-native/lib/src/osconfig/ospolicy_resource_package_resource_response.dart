// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_package_resource_aptresponse.dart';
import 'ospolicy_resource_package_resource_deb_response.dart';
import 'ospolicy_resource_package_resource_goo_get_response.dart';
import 'ospolicy_resource_package_resource_msiresponse.dart';
import 'ospolicy_resource_package_resource_rpmresponse.dart';
import 'ospolicy_resource_package_resource_yumresponse.dart';
import 'ospolicy_resource_package_resource_zypper_response.dart';

/// A resource that manages a system package.
class const OSPolicyResourcePackageResourceResponse({
  /// A package managed by Apt.
  required final pulumi.Input<OSPolicyResourcePackageResourceAPTResponse> apt,

  /// A deb package file.
  required final pulumi.Input<OSPolicyResourcePackageResourceDebResponse> deb,

  /// The desired state the agent should maintain for this package.
  required final pulumi.Input<String> desiredState,

  /// A package managed by GooGet.
  required final pulumi.Input<OSPolicyResourcePackageResourceGooGetResponse>
  googet,

  /// An MSI package.
  required final pulumi.Input<OSPolicyResourcePackageResourceMSIResponse> msi,

  /// An rpm package file.
  required final pulumi.Input<OSPolicyResourcePackageResourceRPMResponse> rpm,

  /// A package managed by YUM.
  required final pulumi.Input<OSPolicyResourcePackageResourceYUMResponse> yum,

  /// A package managed by Zypper.
  required final pulumi.Input<OSPolicyResourcePackageResourceZypperResponse>
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceAPTResponse,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'deb':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceDebResponse,
            Map<String, dynamic>
          >(deb, (value) => value.toMap()),
      'desiredState': desiredState,
      'googet':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceGooGetResponse,
            Map<String, dynamic>
          >(googet, (value) => value.toMap()),
      'msi':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceMSIResponse,
            Map<String, dynamic>
          >(msi, (value) => value.toMap()),
      'rpm':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceRPMResponse,
            Map<String, dynamic>
          >(rpm, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceYUMResponse,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            OSPolicyResourcePackageResourceZypperResponse,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(
        map['apt'],
        OSPolicyResourcePackageResourceAPTResponse.fromMap,
      ),
      deb: pulumi.decodeObjectInput(
        map['deb'],
        OSPolicyResourcePackageResourceDebResponse.fromMap,
      ),
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      googet: pulumi.decodeObjectInput(
        map['googet'],
        OSPolicyResourcePackageResourceGooGetResponse.fromMap,
      ),
      msi: pulumi.decodeObjectInput(
        map['msi'],
        OSPolicyResourcePackageResourceMSIResponse.fromMap,
      ),
      rpm: pulumi.decodeObjectInput(
        map['rpm'],
        OSPolicyResourcePackageResourceRPMResponse.fromMap,
      ),
      yum: pulumi.decodeObjectInput(
        map['yum'],
        OSPolicyResourcePackageResourceYUMResponse.fromMap,
      ),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        OSPolicyResourcePackageResourceZypperResponse.fromMap,
      ),
    );
  }
}
