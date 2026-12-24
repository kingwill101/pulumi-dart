// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_repository_resource_apt_repository_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_goo_repository_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_yum_repository_response_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_zypper_repository_response_osconfig_v1alpha.dart';

/// A resource that manages a package repository.
class const OSPolicyResourceRepositoryResourceResponseOsconfigV1alpha({
  /// An Apt Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceAptRepositoryResponseOsconfigV1alpha
  >
  apt,

  /// A Goo Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceGooRepositoryResponseOsconfigV1alpha
  >
  goo,

  /// A Yum Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceYumRepositoryResponseOsconfigV1alpha
  >
  yum,

  /// A Zypper Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceZypperRepositoryResponseOsconfigV1alpha
  >
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceAptRepositoryResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceGooRepositoryResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceYumRepositoryResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceZypperRepositoryResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(
        map['apt'],
        OSPolicyResourceRepositoryResourceAptRepositoryResponseOsconfigV1alpha
            .fromMap,
      ),
      goo: pulumi.decodeObjectInput(
        map['goo'],
        OSPolicyResourceRepositoryResourceGooRepositoryResponseOsconfigV1alpha
            .fromMap,
      ),
      yum: pulumi.decodeObjectInput(
        map['yum'],
        OSPolicyResourceRepositoryResourceYumRepositoryResponseOsconfigV1alpha
            .fromMap,
      ),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        OSPolicyResourceRepositoryResourceZypperRepositoryResponseOsconfigV1alpha
            .fromMap,
      ),
    );
  }
}
