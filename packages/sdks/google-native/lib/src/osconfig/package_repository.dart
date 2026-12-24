// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_repository.dart';
import 'goo_repository.dart';
import 'yum_repository.dart';
import 'zypper_repository.dart';

/// A package repository.
class const PackageRepository({
  /// An Apt Repository.
  final pulumi.Input<AptRepository?>? apt,

  /// A Goo Repository.
  final pulumi.Input<GooRepository?>? goo,

  /// A Yum Repository.
  final pulumi.Input<YumRepository?>? yum,

  /// A Zypper Repository.
  final pulumi.Input<ZypperRepository?>? zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            AptRepository,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          ?pulumi.Input.mapOptionalInputValue<
            GooRepository,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            YumRepository,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            ZypperRepository,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(map['apt'], AptRepository.fromMap),
      goo: pulumi.decodeOptionalObjectInput(map['goo'], GooRepository.fromMap),
      yum: pulumi.decodeOptionalObjectInput(map['yum'], YumRepository.fromMap),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        ZypperRepository.fromMap,
      ),
    );
  }
}
