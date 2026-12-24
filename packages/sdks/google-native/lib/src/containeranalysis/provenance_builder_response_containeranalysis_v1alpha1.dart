// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_response_containeranalysis_v1alpha1.dart';

class const ProvenanceBuilderResponseContaineranalysisV1alpha1({
  required final pulumi.Input<
    List<ResourceDescriptorResponseContaineranalysisV1alpha1>
  >
  builderDependencies,
  required final pulumi.Input<Map<String, String>> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builderDependencies: pulumi.decodeInput(
        map['builderDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
