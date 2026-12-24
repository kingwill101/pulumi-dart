// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostnames_result_ssl_dcv_delegation_record.dart';
import 'get_custom_hostnames_result_ssl_settings.dart';
import 'get_custom_hostnames_result_ssl_validation_error.dart';
import 'get_custom_hostnames_result_ssl_validation_record.dart';

class const GetCustomHostnamesResultSsl({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  required final pulumi.Input<String> bundleMethod,

  /// The Certificate Authority that will issue the certificate.
  /// Available values: "digicert", "google", "lets*encrypt", "ssl*com".
  required final pulumi.Input<String> certificateAuthority,

  /// The identifier for the Custom CSR that was used.
  required final pulumi.Input<String> customCsrId,

  /// DCV Delegation records for domain validation.
  required final pulumi.Input<
    List<GetCustomHostnamesResultSslDcvDelegationRecord>
  >
  dcvDelegationRecords,

  /// The time the custom certificate expires on.
  required final pulumi.Input<String> expiresOn,

  /// A list of Hostnames on a custom uploaded certificate.
  required final pulumi.Input<List<String>> hosts,

  /// Custom hostname SSL identifier tag.
  required final pulumi.Input<String> id,

  /// The issuer on a custom uploaded certificate.
  required final pulumi.Input<String> issuer,

  /// Domain control validation (DCV) method used for this hostname.
  /// Available values: "http", "txt", "email".
  required final pulumi.Input<String> method,

  /// The serial number on a custom uploaded certificate.
  required final pulumi.Input<String> serialNumber,
  required final pulumi.Input<GetCustomHostnamesResultSslSettings> settings,

  /// The signature on a custom uploaded certificate.
  required final pulumi.Input<String> signature,

  /// Status of the hostname's SSL certificates.
  /// Available values: "initializing", "pending*validation", "deleted", "pending*issuance", "pending*deployment", "pending*deletion", "pending*expiration", "expired", "active", "initializing*timed*out", "validation*timed*out", "issuance*timed*out", "deployment*timed*out", "deletion*timed*out", "pending*cleanup", "staging*deployment", "staging*active", "deactivating", "inactive", "backup*issued", "holding*deployment".
  required final pulumi.Input<String> status,

  /// Level of validation to be used for this hostname. Domain validation (dv) must be used.
  /// Available values: "dv".
  required final pulumi.Input<String> type,

  /// The time the custom certificate was uploaded.
  required final pulumi.Input<String> uploadedOn,

  /// Domain validation errors that have been received by the certificate authority (CA).
  required final pulumi.Input<List<GetCustomHostnamesResultSslValidationError>>
  validationErrors,
  required final pulumi.Input<List<GetCustomHostnamesResultSslValidationRecord>>
  validationRecords,

  /// Indicates whether the certificate covers a wildcard.
  required final pulumi.Input<bool> wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': bundleMethod,
      'certificateAuthority': certificateAuthority,
      'customCsrId': customCsrId,
      'dcvDelegationRecords':
          pulumi.Input.mapInputValue<
            List<GetCustomHostnamesResultSslDcvDelegationRecord>,
            List<Map<String, dynamic>>
          >(
            dcvDelegationRecords,
            (value) =>
                pulumi.Input.encodeList<
                  GetCustomHostnamesResultSslDcvDelegationRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expiresOn': expiresOn,
      'hosts': hosts,
      'id': id,
      'issuer': issuer,
      'method': method,
      'serialNumber': serialNumber,
      'settings':
          pulumi.Input.mapInputValue<
            GetCustomHostnamesResultSslSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'signature': signature,
      'status': status,
      'type': type,
      'uploadedOn': uploadedOn,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<GetCustomHostnamesResultSslValidationError>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCustomHostnamesResultSslValidationError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationRecords':
          pulumi.Input.mapInputValue<
            List<GetCustomHostnamesResultSslValidationRecord>,
            List<Map<String, dynamic>>
          >(
            validationRecords,
            (value) =>
                pulumi.Input.encodeList<
                  GetCustomHostnamesResultSslValidationRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wildcard': wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      customCsrId: pulumi.decodeInput(map['customCsrId'], pulumi.decodeString),
      dcvDelegationRecords: pulumi.decodeInput(
        map['dcvDelegationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomHostnamesResultSslDcvDelegationRecord.fromMap,
        ),
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        GetCustomHostnamesResultSslSettings.fromMap,
      ),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomHostnamesResultSslValidationError.fromMap,
        ),
      ),
      validationRecords: pulumi.decodeInput(
        map['validationRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomHostnamesResultSslValidationRecord.fromMap,
        ),
      ),
      wildcard: pulumi.decodeInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
