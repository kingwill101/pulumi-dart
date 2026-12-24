// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'linked_service_props.dart';

/// {@template pulumi_machinelearningservices_linked_service_args_doc}
/// The set of arguments for LinkedService.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_linked_service_args_doc}
class const LinkedServiceArgs({
  /// Identity for the resource.
  final pulumi.Input<Identity?>? identity,

  /// Friendly name of the linked workspace
  final pulumi.Input<String?>? linkName,

  /// location of the linked service.
  final pulumi.Input<String?>? location,

  /// Friendly name of the linked service
  final pulumi.Input<String?>? name,

  /// LinkedService specific properties.
  final pulumi.Input<LinkedServiceProps?>? properties,

  /// Name of the resource group in which workspace is located.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'linkName': ?linkName,
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceProps,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      linkName: pulumi.decodeOptionalInput(
        map['linkName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        LinkedServiceProps.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
