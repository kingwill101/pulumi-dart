// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_certificate_properties.dart';

/// {@template pulumi_app_managed_certificate_args_doc}
/// The set of arguments for ManagedCertificate.
/// {@endtemplate}
/// {@macro pulumi_app_managed_certificate_args_doc}
class const ManagedCertificateArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Managed Certificate.
  final pulumi.Input<String?>? managedCertificateName,

  /// Certificate resource specific properties
  final pulumi.Input<ManagedCertificateProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'location': ?location,
      'managedCertificateName': ?managedCertificateName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedCertificateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedCertificateName: pulumi.decodeOptionalInput(
        map['managedCertificateName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedCertificateProperties.fromMap,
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
