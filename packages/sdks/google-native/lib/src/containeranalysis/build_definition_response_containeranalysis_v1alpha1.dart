// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_response_containeranalysis_v1alpha1.dart';

class const BuildDefinitionResponseContaineranalysisV1alpha1({
  required final pulumi.Input<String> buildType,
  required final pulumi.Input<Map<String, String>> externalParameters,
  required final pulumi.Input<Map<String, String>> internalParameters,
  required final pulumi.Input<
    List<ResourceDescriptorResponseContaineranalysisV1alpha1>
  >
  resolvedDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildType': buildType,
      'externalParameters': externalParameters,
      'internalParameters': internalParameters,
      'resolvedDependencies':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            resolvedDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildType: pulumi.decodeInput(map['buildType'], pulumi.decodeString),
      externalParameters: pulumi.decodeInput(
        map['externalParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      internalParameters: pulumi.decodeInput(
        map['internalParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resolvedDependencies: pulumi.decodeInput(
        map['resolvedDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
