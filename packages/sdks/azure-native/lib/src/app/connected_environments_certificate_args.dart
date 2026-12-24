// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_properties.dart';

/// {@template pulumi_app_connected_environments_certificate_args_doc}
/// The set of arguments for ConnectedEnvironmentsCertificate.
/// {@endtemplate}
/// {@macro pulumi_app_connected_environments_certificate_args_doc}
class const ConnectedEnvironmentsCertificateArgs({
  /// Name of the Certificate.
  final pulumi.Input<String?>? certificateName,

  /// Name of the Connected Environment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Certificate resource specific properties
  final pulumi.Input<CertificateProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'connectedEnvironmentName': connectedEnvironmentName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      connectedEnvironmentName: pulumi.decodeInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CertificateProperties.fromMap,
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
