// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_pkg_deb_source.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDeb({
  /// Whether dependencies should also be installed. -
  /// install when false: `dpkg -i package` - install when true: `apt-get update
  /// && apt-get -y install package.deb`
  final pulumi.Input<bool?>? pullDeps,

  /// A deb package. Structure is
  /// documented below.
  required final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullDeps': ?pullDeps,
      'source':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullDeps: pulumi.decodeOptionalInput(map['pullDeps'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSource.fromMap,
      ),
    );
  }
}
