// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_repository_resource_apt_repository_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_goo_repository_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_yum_repository_osconfig_v1alpha.dart';
import 'ospolicy_resource_repository_resource_zypper_repository_osconfig_v1alpha.dart';

/// A resource that manages a package repository.
class const OSPolicyResourceRepositoryResourceOsconfigV1alpha({
  /// An Apt Repository.
  final pulumi.Input<
    OSPolicyResourceRepositoryResourceAptRepositoryOsconfigV1alpha?
  >?
  apt,

  /// A Goo Repository.
  final pulumi.Input<
    OSPolicyResourceRepositoryResourceGooRepositoryOsconfigV1alpha?
  >?
  goo,

  /// A Yum Repository.
  final pulumi.Input<
    OSPolicyResourceRepositoryResourceYumRepositoryOsconfigV1alpha?
  >?
  yum,

  /// A Zypper Repository.
  final pulumi.Input<
    OSPolicyResourceRepositoryResourceZypperRepositoryOsconfigV1alpha?
  >?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceAptRepositoryOsconfigV1alpha,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceGooRepositoryOsconfigV1alpha,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceYumRepositoryOsconfigV1alpha,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceZypperRepositoryOsconfigV1alpha,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OSPolicyResourceRepositoryResourceAptRepositoryOsconfigV1alpha.fromMap,
      ),
      goo: pulumi.decodeOptionalObjectInput(
        map['goo'],
        OSPolicyResourceRepositoryResourceGooRepositoryOsconfigV1alpha.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OSPolicyResourceRepositoryResourceYumRepositoryOsconfigV1alpha.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OSPolicyResourceRepositoryResourceZypperRepositoryOsconfigV1alpha
            .fromMap,
      ),
    );
  }
}
