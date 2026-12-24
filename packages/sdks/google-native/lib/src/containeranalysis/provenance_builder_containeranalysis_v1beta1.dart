// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_containeranalysis_v1beta1.dart';

class const ProvenanceBuilderContaineranalysisV1beta1({
  final pulumi.Input<List<ResourceDescriptorContaineranalysisV1beta1>?>?
  builderDependencies,
  final pulumi.Input<String?>? id,
  final pulumi.Input<Map<String, String>?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptorContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorContaineranalysisV1beta1,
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
          ResourceDescriptorContaineranalysisV1beta1.fromMap,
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
