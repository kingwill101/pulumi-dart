// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';
import 'data_box_secret_response.dart';
import 'dc_access_security_code_response.dart';

/// The secrets related to a databox job.
class const DataboxJobSecretsResponse({
  /// Dc Access Security Code for Customer Managed Shipping
  required final pulumi.Input<DcAccessSecurityCodeResponse>
  dcAccessSecurityCode,

  /// Error while fetching the secrets.
  required final pulumi.Input<CloudErrorResponse> error,

  /// Used to indicate what type of job secrets object.
  /// Expected value is 'DataBox'.
  required final pulumi.Input<String> jobSecretsType,

  /// Contains the list of secret objects for a job.
  final pulumi.Input<List<DataBoxSecretResponse>?>? podSecrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'podSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataBoxSecretResponse>,
            List<Map<String, dynamic>>
          >(
            podSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxSecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dcAccessSecurityCode: pulumi.decodeObjectInput(
        map['dcAccessSecurityCode'],
        DcAccessSecurityCodeResponse.fromMap,
      ),
      error: pulumi.decodeObjectInput(map['error'], CloudErrorResponse.fromMap),
      jobSecretsType: pulumi.decodeInput(
        map['jobSecretsType'],
        pulumi.decodeString,
      ),
      podSecrets: pulumi.decodeOptionalInput(
        map['podSecrets'],
        (value) =>
            pulumi.decodeObjectList(value, DataBoxSecretResponse.fromMap),
      ),
    );
  }
}
