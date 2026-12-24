// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor.dart';

class const ProvenanceBuilder({
  final pulumi.Input<List<ResourceDescriptor>?>? builderDependencies,
  final pulumi.Input<String?>? id,
  final pulumi.Input<Map<String, String>?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptor>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderDependencies: pulumi.decodeOptionalInput(
        map['builderDependencies'],
        (value) => pulumi.decodeObjectList(value, ResourceDescriptor.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
