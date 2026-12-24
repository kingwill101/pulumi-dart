// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'options_deploymentmanager_v2beta.dart';

/// CollectionOverride allows resource handling overrides for specific resources within a BaseType
class const CollectionOverrideDeploymentmanagerV2beta({
  /// The collection that identifies this resource within its service.
  final pulumi.Input<String?>? collection,

  /// The options to apply to this resource-level override
  final pulumi.Input<OptionsDeploymentmanagerV2beta?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': ?collection,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            OptionsDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        OptionsDeploymentmanagerV2beta.fromMap,
      ),
    );
  }
}
