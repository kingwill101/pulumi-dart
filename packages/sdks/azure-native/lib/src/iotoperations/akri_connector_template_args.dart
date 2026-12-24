// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_properties.dart';
import 'extended_location.dart';

/// {@template pulumi_iotoperations_akri_connector_template_args_doc}
/// The set of arguments for AkriConnectorTemplate.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_akri_connector_template_args_doc}
class const AkriConnectorTemplateArgs({
  /// Name of AkriConnectorTemplate resource.
  final pulumi.Input<String?>? akriConnectorTemplateName,

  /// Edge location of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<AkriConnectorTemplateProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'akriConnectorTemplateName': ?akriConnectorTemplateName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'instanceName': instanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      akriConnectorTemplateName: pulumi.decodeOptionalInput(
        map['akriConnectorTemplateName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AkriConnectorTemplateProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
