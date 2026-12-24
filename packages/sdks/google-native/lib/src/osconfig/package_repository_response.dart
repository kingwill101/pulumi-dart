// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_repository_response.dart';
import 'goo_repository_response.dart';
import 'yum_repository_response.dart';
import 'zypper_repository_response.dart';

/// A package repository.
class const PackageRepositoryResponse({
  /// An Apt Repository.
  required final pulumi.Input<AptRepositoryResponse> apt,

  /// A Goo Repository.
  required final pulumi.Input<GooRepositoryResponse> goo,

  /// A Yum Repository.
  required final pulumi.Input<YumRepositoryResponse> yum,

  /// A Zypper Repository.
  required final pulumi.Input<ZypperRepositoryResponse> zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          pulumi.Input.mapInputValue<
            AptRepositoryResponse,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          pulumi.Input.mapInputValue<
            GooRepositoryResponse,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          pulumi.Input.mapInputValue<
            YumRepositoryResponse,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          pulumi.Input.mapInputValue<
            ZypperRepositoryResponse,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeObjectInput(map['apt'], AptRepositoryResponse.fromMap),
      goo: pulumi.decodeObjectInput(map['goo'], GooRepositoryResponse.fromMap),
      yum: pulumi.decodeObjectInput(map['yum'], YumRepositoryResponse.fromMap),
      zypper: pulumi.decodeObjectInput(
        map['zypper'],
        ZypperRepositoryResponse.fromMap,
      ),
    );
  }
}
