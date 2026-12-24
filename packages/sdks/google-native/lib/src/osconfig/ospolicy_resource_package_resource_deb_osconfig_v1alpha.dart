// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_osconfig_v1alpha.dart';

/// A deb package file. dpkg packages only support INSTALLED state.
class const OSPolicyResourcePackageResourceDebOsconfigV1alpha({
  /// Whether dependencies should also be installed. - install when false: `dpkg -i package` - install when true: `apt-get update && apt-get -y install package.deb`
  final pulumi.Input<bool?>? pullDeps,

  /// A deb package.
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
