// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_reference_properties.dart';

/// {@template pulumi_edge_configuration_reference_args_doc}
/// The set of arguments for ConfigurationReference.
/// {@endtemplate}
/// {@macro pulumi_edge_configuration_reference_args_doc}
class const ConfigurationReferenceArgs({
  /// The name of the ConfigurationReference
  final pulumi.Input<String?>? configurationReferenceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ConfigurationReferenceProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationReferenceName': ?configurationReferenceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationReferenceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationReferenceName: pulumi.decodeOptionalInput(
        map['configurationReferenceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConfigurationReferenceProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
