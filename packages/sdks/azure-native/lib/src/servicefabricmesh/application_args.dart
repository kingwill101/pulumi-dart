// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_description.dart';
import 'service_resource_description.dart';

/// {@template pulumi_servicefabricmesh_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_application_args_doc}
class const ApplicationArgs({
  /// The identity of the application.
  final pulumi.Input<String?>? applicationResourceName,

  /// Internal - used by Visual Studio to setup the debugging session on the local development environment.
  final pulumi.Input<String?>? debugParams,

  /// User readable description of the application.
  final pulumi.Input<String?>? description,

  /// Describes the diagnostics definition and usage for an application resource.
  final pulumi.Input<DiagnosticsDescription?>? diagnostics,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// Describes the services in the application. This property is used to create or modify services of the application. On get only the name of the service is returned. The service description can be obtained by querying for the service resource.
  final pulumi.Input<List<ServiceResourceDescription>?>? services,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationResourceName': ?applicationResourceName,
      'debugParams': ?debugParams,
      'description': ?description,
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsDescription,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceResourceDescription>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceResourceDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationResourceName: pulumi.decodeOptionalInput(
        map['applicationResourceName'],
        pulumi.decodeString,
      ),
      debugParams: pulumi.decodeOptionalInput(
        map['debugParams'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        DiagnosticsDescription.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceResourceDescription.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
