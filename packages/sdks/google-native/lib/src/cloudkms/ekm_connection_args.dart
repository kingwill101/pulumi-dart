// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ekm_connection_key_management_mode.dart';
import 'service_resolver.dart';

/// {@template pulumi_cloudkms_v1_ekm_connection_args_doc}
/// The set of arguments for EkmConnection.
/// {@endtemplate}
/// {@macro pulumi_cloudkms_v1_ekm_connection_args_doc}
class const EkmConnectionArgs({
  /// Optional. Identifies the EKM Crypto Space that this EkmConnection maps to. Note: This field is required if KeyManagementMode is CLOUD_KMS.
  final pulumi.Input<String?>? cryptoSpacePath,

  /// Required. It must be unique within a location and match the regular expression `[a-zA-Z0-9_-]{1,63}`.
  final pulumi.Input<String?>? ekmConnectionId,

  /// Optional. Etag of the currently stored EkmConnection.
  final pulumi.Input<String?>? etag,

  /// Optional. Describes who can perform control plane operations on the EKM. If unset, this defaults to MANUAL.
  final pulumi.Input<EkmConnectionKeyManagementMode?>? keyManagementMode,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// A list of ServiceResolvers where the EKM can be reached. There should be one ServiceResolver per EKM replica. Currently, only a single ServiceResolver is supported.
  final pulumi.Input<List<ServiceResolver>?>? serviceResolvers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoSpacePath': ?cryptoSpacePath,
      'ekmConnectionId': ?ekmConnectionId,
      'etag': ?etag,
      'keyManagementMode':
          ?pulumi.Input.mapOptionalInputValue<
            EkmConnectionKeyManagementMode,
            String
          >(keyManagementMode, (value) => value.wireValue),
      'location': ?location,
      'project': ?project,
      'serviceResolvers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceResolver>,
            List<Map<String, dynamic>>
          >(
            serviceResolvers,
            (value) =>
                pulumi.Input.encodeList<ServiceResolver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoSpacePath: pulumi.decodeOptionalInput(
        map['cryptoSpacePath'],
        pulumi.decodeString,
      ),
      ekmConnectionId: pulumi.decodeOptionalInput(
        map['ekmConnectionId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      keyManagementMode: pulumi.decodeEnumOptionalInput(
        map['keyManagementMode'],
        EkmConnectionKeyManagementMode.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceResolvers: pulumi.decodeOptionalInput(
        map['serviceResolvers'],
        (value) => pulumi.decodeObjectList(value, ServiceResolver.fromMap),
      ),
    );
  }
}
