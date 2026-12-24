// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_os_policy_resource_group_resource_pkg_deb_source_gcs.dart';
import 'os_policy_assignment_os_policy_resource_group_resource_pkg_deb_source_remote.dart';

class const OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSource({
  /// Defaults to false. When false, files are
  /// subject to validations based on the file type: Remote: A checksum must be
  /// specified. Cloud Storage: An object generation number must be specified.
  final pulumi.Input<bool?>? allowInsecure,

  /// A Cloud Storage object. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceGcs?
  >?
  gcs,

  /// A local path within the VM to use.
  final pulumi.Input<String?>? localPath,

  /// A generic remote file. Structure is
  /// documented below.
  final pulumi.Input<
    OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceRemote?
  >?
  remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': ?allowInsecure,
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'localPath': ?localPath,
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceGcs.fromMap,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        OsPolicyAssignmentOsPolicyResourceGroupResourcePkgDebSourceRemote
            .fromMap,
      ),
    );
  }
}
