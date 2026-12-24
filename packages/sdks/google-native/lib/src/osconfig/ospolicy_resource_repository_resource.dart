// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_repository_resource_apt_repository.dart';
import 'ospolicy_resource_repository_resource_goo_repository.dart';
import 'ospolicy_resource_repository_resource_yum_repository.dart';
import 'ospolicy_resource_repository_resource_zypper_repository.dart';

/// A resource that manages a package repository.
class const OSPolicyResourceRepositoryResource({
  /// An Apt Repository.
  final pulumi.Input<OSPolicyResourceRepositoryResourceAptRepository?>? apt,

  /// A Goo Repository.
  final pulumi.Input<OSPolicyResourceRepositoryResourceGooRepository?>? goo,

  /// A Yum Repository.
  final pulumi.Input<OSPolicyResourceRepositoryResourceYumRepository?>? yum,

  /// A Zypper Repository.
  final pulumi.Input<OSPolicyResourceRepositoryResourceZypperRepository?>?
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceAptRepository,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceGooRepository,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceYumRepository,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            OSPolicyResourceRepositoryResourceZypperRepository,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        OSPolicyResourceRepositoryResourceAptRepository.fromMap,
      ),
      goo: pulumi.decodeOptionalObjectInput(
        map['goo'],
        OSPolicyResourceRepositoryResourceGooRepository.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        OSPolicyResourceRepositoryResourceYumRepository.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        OSPolicyResourceRepositoryResourceZypperRepository.fromMap,
      ),
    );
  }
}
