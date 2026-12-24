// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_descriptor.dart';

class const BuildDefinition({
  final pulumi.Input<String?>? buildType,
  final pulumi.Input<Map<String, String>?>? externalParameters,
  final pulumi.Input<Map<String, String>?>? internalParameters,
  final pulumi.Input<List<ResourceDescriptor>?>? resolvedDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildType': ?buildType,
      'externalParameters': ?externalParameters,
      'internalParameters': ?internalParameters,
      'resolvedDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptor>,
            List<Map<String, dynamic>>
          >(
            resolvedDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptor,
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
        (value) => pulumi.decodeObjectList(value, ResourceDescriptor.fromMap),
      ),
    );
  }
}
