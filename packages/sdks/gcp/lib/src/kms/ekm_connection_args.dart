// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ekm_connection_service_resolver.dart';

/// {@template pulumi_kms_ekm_connection_ekm_connection_args_doc}
/// The set of arguments for EkmConnection.
/// {@endtemplate}
/// {@macro pulumi_kms_ekm_connection_ekm_connection_args_doc}
class const EkmConnectionArgs({
  /// Optional. Identifies the EKM Crypto Space that this EkmConnection maps to. Note: This field is required if KeyManagementMode is CLOUD_KMS.
  final pulumi.Input<String?>? cryptoSpacePath,

  /// Optional. Etag of the currently stored EkmConnection.
  final pulumi.Input<String?>? etag,

  /// Optional. Describes who can perform control plane operations on the EKM. If unset, this defaults to MANUAL
  /// Default value is `MANUAL`.
  /// Possible values are: `MANUAL`, `CLOUD_KMS`.
  final pulumi.Input<String?>? keyManagementMode,

  /// The location for the EkmConnection.
  /// A full list of valid locations can be found by running `gcloud kms locations list`.
  required final pulumi.Input<String> location,

  /// The resource name for the EkmConnection.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A list of ServiceResolvers where the EKM can be reached. There should be one ServiceResolver per EKM replica. Currently, only a single ServiceResolver is supported
  /// Structure is documented below.
  required final pulumi.Input<List<EkmConnectionServiceResolver>>
  serviceResolvers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoSpacePath': ?cryptoSpacePath,
      'etag': ?etag,
      'keyManagementMode': ?keyManagementMode,
      'location': location,
      'name': ?name,
      'project': ?project,
      'serviceResolvers':
          pulumi.Input.mapInputValue<
            List<EkmConnectionServiceResolver>,
            List<Map<String, dynamic>>
          >(
            serviceResolvers,
            (value) =>
                pulumi.Input.encodeList<
                  EkmConnectionServiceResolver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoSpacePath: pulumi.decodeOptionalInput(
        map['cryptoSpacePath'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      keyManagementMode: pulumi.decodeOptionalInput(
        map['keyManagementMode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceResolvers: pulumi.decodeInput(
        map['serviceResolvers'],
        (value) => pulumi.decodeObjectList(
          value,
          EkmConnectionServiceResolver.fromMap,
        ),
      ),
    );
  }
}
