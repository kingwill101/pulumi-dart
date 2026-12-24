// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_attributes.dart';

/// {@template pulumi_apphub_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_apphub_service_service_args_doc}
class const ServiceArgs({
  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  required final pulumi.Input<String> applicationId,

  /// Consumer provided attributes.
  /// Structure is documented below.
  final pulumi.Input<ServiceAttributes?>? attributes,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-defined description of a Service.
  final pulumi.Input<String?>? description,

  /// Immutable. The resource name of the original discovered service.
  required final pulumi.Input<String> discoveredService,

  /// User-defined name for the Service.
  final pulumi.Input<String?>? displayName,

  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Service identifier.
  required final pulumi.Input<String> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'discoveredService': discoveredService,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'serviceId': serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        ServiceAttributes.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveredService: pulumi.decodeInput(
        map['discoveredService'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
    );
  }
}
