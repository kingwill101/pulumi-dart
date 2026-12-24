// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_containeranalysis_v1alpha1.dart';

class const BuildDefinitionContaineranalysisV1alpha1({
  final pulumi.Input<String?>? buildType,
  final pulumi.Input<Map<String, String>?>? externalParameters,
  final pulumi.Input<Map<String, String>?>? internalParameters,
  final pulumi.Input<List<ResourceDescriptorContaineranalysisV1alpha1>?>?
  resolvedDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildType': ?buildType,
      'externalParameters': ?externalParameters,
      'internalParameters': ?internalParameters,
      'resolvedDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptorContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            resolvedDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildType: pulumi.decodeOptionalInput(
        map['buildType'],
        pulumi.decodeString,
      ),
      externalParameters: pulumi.decodeOptionalInput(
        map['externalParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      internalParameters: pulumi.decodeOptionalInput(
        map['internalParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resolvedDependencies: pulumi.decodeOptionalInput(
        map['resolvedDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
