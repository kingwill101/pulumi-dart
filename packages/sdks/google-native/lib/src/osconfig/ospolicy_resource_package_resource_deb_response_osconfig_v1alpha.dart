// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_response_osconfig_v1alpha.dart';

/// A deb package file. dpkg packages only support INSTALLED state.
class const OSPolicyResourcePackageResourceDebResponseOsconfigV1alpha({
  /// Whether dependencies should also be installed. - install when false: `dpkg -i package` - install when true: `apt-get update && apt-get -y install package.deb`
  required final pulumi.Input<bool> pullDeps,

  /// A deb package.
  required final pulumi.Input<OSPolicyResourceFileResponseOsconfigV1alpha>
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullDeps': pullDeps,
      'source':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullDeps: pulumi.decodeInput(map['pullDeps'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        OSPolicyResourceFileResponseOsconfigV1alpha.fromMap,
      ),
    );
  }
}
