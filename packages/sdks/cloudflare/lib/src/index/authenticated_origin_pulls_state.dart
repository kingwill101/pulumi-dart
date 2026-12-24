// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authenticated_origin_pulls_config.dart';

/// Input properties used for looking up and filtering AuthenticatedOriginPulls resources.
class const AuthenticatedOriginPullsState({
  /// Identifier.
  final pulumi.Input<String?>? certId,

  /// Status of the certificate or the association.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final pulumi.Input<String?>? certStatus,

  /// The time when the certificate was updated.
  final pulumi.Input<String?>? certUpdatedAt,

  /// The time when the certificate was uploaded.
  final pulumi.Input<String?>? certUploadedOn,

  /// The hostname certificate.
  final pulumi.Input<String?>? certificate,
  final pulumi.Input<List<AuthenticatedOriginPullsConfig>?>? configs,

  /// The time when the certificate was created.
  final pulumi.Input<String?>? createdAt,

  /// Indicates whether hostname-level authenticated origin pulls is enabled. A null value voids the association.
  final pulumi.Input<bool?>? enabled,

  /// The date when the certificate expires.
  final pulumi.Input<String?>? expiresOn,

  /// The hostname on the origin for which the client certificate uploaded will be used.
  final pulumi.Input<String?>? hostname,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,

  /// The hostname certificate's private key.
  final pulumi.Input<String?>? privateKey,

  /// The serial number on the uploaded certificate.
  final pulumi.Input<String?>? serialNumber,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// Status of the certificate or the association.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final pulumi.Input<String?>? status,

  /// The time when the certificate was updated.
  final pulumi.Input<String?>? updatedAt,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certId': ?certId,
      'certStatus': ?certStatus,
      'certUpdatedAt': ?certUpdatedAt,
      'certUploadedOn': ?certUploadedOn,
      'certificate': ?certificate,
      'configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthenticatedOriginPullsConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  AuthenticatedOriginPullsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'expiresOn': ?expiresOn,
      'hostname': ?hostname,
      'issuer': ?issuer,
      'privateKey': ?privateKey,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certId: pulumi.decodeOptionalInput(map['certId'], pulumi.decodeString),
      certStatus: pulumi.decodeOptionalInput(
        map['certStatus'],
        pulumi.decodeString,
      ),
      certUpdatedAt: pulumi.decodeOptionalInput(
        map['certUpdatedAt'],
        pulumi.decodeString,
      ),
      certUploadedOn: pulumi.decodeOptionalInput(
        map['certUploadedOn'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthenticatedOriginPullsConfig.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
