// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_osconfig_v1alpha.dart';

/// An RPM package file. RPM packages only support INSTALLED state.
class const OSPolicyResourcePackageResourceRPMOsconfigV1alpha({
  /// Whether dependencies should also be installed. - install when false: `rpm --upgrade --replacepkgs package.rpm` - install when true: `yum -y install package.rpm` or `zypper -y install package.rpm`
  final pulumi.Input<bool?>? pullDeps,

  /// An rpm package.
  required final pulumi.Input<OSPolicyResourceFileOsconfigV1alpha> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullDeps': ?pullDeps,
      'source':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileOsconfigV1alpha,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullDeps: pulumi.decodeOptionalInput(map['pullDeps'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        OSPolicyResourceFileOsconfigV1alpha.fromMap,
      ),
    );
  }
}
