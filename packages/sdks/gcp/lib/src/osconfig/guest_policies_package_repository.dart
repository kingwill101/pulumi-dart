// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_policies_package_repository_apt.dart';
import 'guest_policies_package_repository_goo.dart';
import 'guest_policies_package_repository_yum.dart';
import 'guest_policies_package_repository_zypper.dart';

class const GuestPoliciesPackageRepository({
  /// An Apt Repository.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesPackageRepositoryApt?>? apt,

  /// A Goo Repository.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesPackageRepositoryGoo?>? goo,

  /// A Yum Repository.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesPackageRepositoryYum?>? yum,

  /// A Zypper Repository.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesPackageRepositoryZypper?>? zypper,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apt':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesPackageRepositoryApt,
            Map<String, dynamic>
          >(apt, (value) => value.toMap()),
      'goo':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesPackageRepositoryGoo,
            Map<String, dynamic>
          >(goo, (value) => value.toMap()),
      'yum':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesPackageRepositoryYum,
            Map<String, dynamic>
          >(yum, (value) => value.toMap()),
      'zypper':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesPackageRepositoryZypper,
            Map<String, dynamic>
          >(zypper, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apt: pulumi.decodeOptionalObjectInput(
        map['apt'],
        GuestPoliciesPackageRepositoryApt.fromMap,
      ),
      goo: pulumi.decodeOptionalObjectInput(
        map['goo'],
        GuestPoliciesPackageRepositoryGoo.fromMap,
      ),
      yum: pulumi.decodeOptionalObjectInput(
        map['yum'],
        GuestPoliciesPackageRepositoryYum.fromMap,
      ),
      zypper: pulumi.decodeOptionalObjectInput(
        map['zypper'],
        GuestPoliciesPackageRepositoryZypper.fromMap,
      ),
    );
  }
}
