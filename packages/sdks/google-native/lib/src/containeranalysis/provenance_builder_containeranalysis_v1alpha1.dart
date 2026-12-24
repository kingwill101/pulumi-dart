// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_containeranalysis_v1alpha1.dart';

class const ProvenanceBuilderContaineranalysisV1alpha1({
  final pulumi.Input<List<ResourceDescriptorContaineranalysisV1alpha1>?>?
  builderDependencies,
  final pulumi.Input<String?>? id,
  final pulumi.Input<Map<String, String>?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptorContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorContaineranalysisV1alpha1,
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
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorContaineranalysisV1alpha1.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
