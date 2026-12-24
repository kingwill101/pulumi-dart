// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';
import 'data_box_heavy_secret_response.dart';
import 'dc_access_security_code_response.dart';

/// The secrets related to a databox heavy job.
class const DataBoxHeavyJobSecretsResponse({
  /// Contains the list of secret objects for a databox heavy job.
  required final pulumi.Input<List<DataBoxHeavySecretResponse>>
  cabinetPodSecrets,

  /// Dc Access Security Code for Customer Managed Shipping
  required final pulumi.Input<DcAccessSecurityCodeResponse>
  dcAccessSecurityCode,

  /// Error while fetching the secrets.
  required final pulumi.Input<CloudErrorResponse> error,

  /// Used to indicate what type of job secrets object.
  /// Expected value is 'DataBoxHeavy'.
  required final pulumi.Input<String> jobSecretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cabinetPodSecrets':
          pulumi.Input.mapInputValue<
            List<DataBoxHeavySecretResponse>,
            List<Map<String, dynamic>>
          >(
            cabinetPodSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxHeavySecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dcAccessSecurityCode':
          pulumi.Input.mapInputValue<
            DcAccessSecurityCodeResponse,
            Map<String, dynamic>
          >(dcAccessSecurityCode, (value) => value.toMap()),
      'error':
          pulumi.Input.mapInputValue<CloudErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'jobSecretsType': jobSecretsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cabinetPodSecrets: pulumi.decodeInput(
        map['cabinetPodSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, DataBoxHeavySecretResponse.fromMap),
      ),
      dcAccessSecurityCode: pulumi.decodeObjectInput(
        map['dcAccessSecurityCode'],
        DcAccessSecurityCodeResponse.fromMap,
      ),
      error: pulumi.decodeObjectInput(map['error'], CloudErrorResponse.fromMap),
      jobSecretsType: pulumi.decodeInput(
        map['jobSecretsType'],
        pulumi.decodeString,
      ),
    );
  }
}
