// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_response_containeranalysis_v1beta1.dart';

class const ProvenanceBuilderResponseContaineranalysisV1beta1({
  required final pulumi.Input<
    List<ResourceDescriptorResponseContaineranalysisV1beta1>
  >
  builderDependencies,
  required final pulumi.Input<Map<String, String>> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponseContaineranalysisV1beta1,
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
          ResourceDescriptorResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
