// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_response.dart';

class const BuildDefinitionResponse({
  required final pulumi.Input<String> buildType,
  required final pulumi.Input<Map<String, String>> externalParameters,
  required final pulumi.Input<Map<String, String>> internalParameters,
  required final pulumi.Input<List<ResourceDescriptorResponse>>
  resolvedDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildType': buildType,
      'externalParameters': externalParameters,
      'internalParameters': internalParameters,
      'resolvedDependencies':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponse>,
            List<Map<String, dynamic>>
          >(
            resolvedDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, ResourceDescriptorResponse.fromMap),
      ),
    );
  }
}
