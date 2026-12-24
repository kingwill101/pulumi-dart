// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'options_response_deploymentmanager_v2beta.dart';

/// CollectionOverride allows resource handling overrides for specific resources within a BaseType
class const CollectionOverrideResponseDeploymentmanagerV2beta({
  /// The collection that identifies this resource within its service.
  required final pulumi.Input<String> collection,

  /// The options to apply to this resource-level override
  required final pulumi.Input<OptionsResponseDeploymentmanagerV2beta> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': collection,
      'options':
          pulumi.Input.mapInputValue<
            OptionsResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      options: pulumi.decodeObjectInput(
        map['options'],
        OptionsResponseDeploymentmanagerV2beta.fromMap,
      ),
    );
  }
}
