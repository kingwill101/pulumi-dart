// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_pkg_msi_source.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsi({
  /// Additional properties to use during installation.
  /// This should be in the format of Property=Setting. Appended to the defaults
  /// of `ACTION=INSTALL REBOOT=ReallySuppress`.
  final pulumi.Input<List<String>?>? properties,

  /// The MSI package. Structure is
  /// documented below.
  required final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsiSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'source':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsiSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgMsiSource.fromMap,
      ),
    );
  }
}
