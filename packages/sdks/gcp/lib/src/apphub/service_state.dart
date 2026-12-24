// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_attributes.dart';
import 'service_service_property.dart';
import 'service_service_reference.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  final pulumi.Input<String?>? applicationId,

  /// Consumer provided attributes.
  /// Structure is documented below.
  final pulumi.Input<ServiceAttributes?>? attributes,

  /// Output only. Create time.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? discoveredService,

  /// User-defined name for the Service.
  final pulumi.Input<String?>? displayName,

  /// Part of `parent`.  Full resource name of a parent Application. Example: projects/{HOST_PROJECT_ID}/locations/{LOCATION}/applications/{APPLICATION_ID}
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of a Service. Format:
  /// "projects/{host-project-id}/locations/{location}/applications/{application-id}/services/{service-id}"
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Service identifier.
  final pulumi.Input<String?>? serviceId,

  /// Properties of an underlying cloud resource that can comprise a Service.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceServiceProperty>?>? serviceProperties,

  /// Reference to an underlying networking resource that can comprise a Service.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceServiceReference>?>? serviceReferences,

  /// Output only. Service state. Possible values: STATE_UNSPECIFIED CREATING ACTIVE DELETING DETACHED
  final pulumi.Input<String?>? state,

  /// Output only. A universally unique identifier (UUID) for the `Service` in the UUID4
  /// format.
  final pulumi.Input<String?>? uid,

  /// Output only. Update time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'discoveredService': ?discoveredService,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serviceId': ?serviceId,
      'serviceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceServiceProperty>,
            List<Map<String, dynamic>>
          >(
            serviceProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceServiceReference>,
            List<Map<String, dynamic>>
          >(
            serviceReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        ServiceAttributes.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveredService: pulumi.decodeOptionalInput(
        map['discoveredService'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      serviceProperties: pulumi.decodeOptionalInput(
        map['serviceProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceServiceProperty.fromMap),
      ),
      serviceReferences: pulumi.decodeOptionalInput(
        map['serviceReferences'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceServiceReference.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
