// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor_response.dart';

class const ProvenanceBuilderResponse({
  required final pulumi.Input<List<ResourceDescriptorResponse>>
  builderDependencies,
  required final pulumi.Input<Map<String, String>> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builderDependencies':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponse>,
            List<Map<String, dynamic>>
          >(
            builderDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, ResourceDescriptorResponse.fromMap),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
