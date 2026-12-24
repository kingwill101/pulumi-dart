// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kind.dart';
import 'services_properties.dart';
import 'services_resource_identity.dart';

/// {@template pulumi_m365securityandcompliance_private_link_services_for_o365_management_activity_apiargs_doc}
/// The set of arguments for PrivateLinkServicesForO365ManagementActivityAPI.
/// {@endtemplate}
/// {@macro pulumi_m365securityandcompliance_private_link_services_for_o365_management_activity_apiargs_doc}
class const PrivateLinkServicesForO365ManagementActivityAPIArgs({
  /// Setting indicating whether the service has a managed identity associated with it.
  final pulumi.Input<ServicesResourceIdentity?>? identity,

  /// The kind of the service.
  required final pulumi.Input<Kind> kind,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The common properties of a service.
  final pulumi.Input<ServicesProperties?>? properties,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service instance.
  final pulumi.Input<String?>? resourceName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServicesResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': pulumi.Input.mapInputValue<Kind, String>(
        kind,
        (value) => value.wireValue,
      ),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ServicesProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServicesResourceIdentity.fromMap,
      ),
      kind: pulumi.decodeEnumInput(map['kind'], Kind.fromValue),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ServicesProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
