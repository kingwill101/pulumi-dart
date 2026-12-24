// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy_resource_file_osconfig_v1alpha.dart';

/// An MSI package. MSI packages only support INSTALLED state.
class const OSPolicyResourcePackageResourceMSIOsconfigV1alpha({
  /// Additional properties to use during installation. This should be in the format of Property=Setting. Appended to the defaults of `ACTION=INSTALL REBOOT=ReallySuppress`.
  final pulumi.Input<List<String>?>? properties,

  /// The MSI package.
  required final pulumi.Input<OSPolicyResourceFileOsconfigV1alpha> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'source':
          pulumi.Input.mapInputValue<
            OSPolicyResourceFileOsconfigV1alpha,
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
        OSPolicyResourceFileOsconfigV1alpha.fromMap,
      ),
    );
  }
}
