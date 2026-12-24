// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_repository_resource_apt_repository_response.dart';
import 'ospolicy_resource_repository_resource_goo_repository_response.dart';
import 'ospolicy_resource_repository_resource_yum_repository_response.dart';
import 'ospolicy_resource_repository_resource_zypper_repository_response.dart';

/// A resource that manages a package repository.
class const OSPolicyResourceRepositoryResourceResponse({
  /// An Apt Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceAptRepositoryResponse
  >
  apt,

  /// A Goo Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceGooRepositoryResponse
  >
  goo,

  /// A Yum Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceYumRepositoryResponse
  >
  yum,

  /// A Zypper Repository.
  required final pulumi.Input<
    OSPolicyResourceRepositoryResourceZypperRepositoryResponse
  >
  zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceAptRepositoryResponse,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceGooRepositoryResponse,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceYumRepositoryResponse,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            OSPolicyResourceRepositoryResourceZypperRepositoryResponse,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(
        map['apt'],
        OSPolicyResourceRepositoryResourceAptRepositoryResponse.fromMap,
      ),
      goo: pulumi.decodeObjectInput(
        map['goo'],
        OSPolicyResourceRepositoryResourceGooRepositoryResponse.fromMap,
      ),
      yum: pulumi.decodeObjectInput(
        map['yum'],
        OSPolicyResourceRepositoryResourceYumRepositoryResponse.fromMap,
      ),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        OSPolicyResourceRepositoryResourceZypperRepositoryResponse.fromMap,
      ),
    );
  }
}
