// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';

/// {@template pulumi_edge_diagnostic_args_doc}
/// The set of arguments for Diagnostic.
/// {@endtemplate}
/// {@macro pulumi_edge_diagnostic_args_doc}
class const DiagnosticArgs({
  /// Name of Diagnostic.
  final pulumi.Input<String?>? diagnosticName,

  /// The complex type of the extended location.
  final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation?>?
  extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticName': ?diagnosticName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticName: pulumi.decodeOptionalInput(
        map['diagnosticName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
