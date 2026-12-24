// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_response.dart';

/// A deb package file. dpkg packages only support INSTALLED state.
class const OSPolicyResourcePackageResourceDebResponse({
  /// Whether dependencies should also be installed. - install when false: `dpkg -i package` - install when true: `apt-get update && apt-get -y install package.deb`
  required final pulumi.Input<bool> pullDeps,

  /// A deb package.
  required final pulumi.Input<OSPolicyResourceFileResponse> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pullDeps': pullDeps,
      'source':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pullDeps: pulumi.decodeInput(map['pullDeps'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        OSPolicyResourceFileResponse.fromMap,
      ),
    );
  }
}
