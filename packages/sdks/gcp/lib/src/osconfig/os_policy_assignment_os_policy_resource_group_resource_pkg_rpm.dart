// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_pkg_rpm_source.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpm({
  /// Whether dependencies should also be installed. -
  /// install when false: `rpm --upgrade --replacepkgs package.rpm` - install when
  /// true: `yum -y install package.rpm` or `zypper -y install package.rpm`
  final pulumi.Input<bool?>? pullDeps,

  /// An rpm package. Structure is
  /// documented below.
  required final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpmSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullDeps': ?pullDeps,
      'source':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpmSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullDeps: pulumi.decodeOptionalInput(map['pullDeps'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgRpmSource.fromMap,
      ),
    );
  }
}
