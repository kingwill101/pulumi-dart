// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';
import 'dc_access_security_code_response.dart';
import 'disk_secret_response.dart';

/// The secrets related to customer disk job.
class const CustomerDiskJobSecretsResponse({
  /// Carrier Account Number of the customer
  required final pulumi.Input<String> carrierAccountNumber,

  /// Dc Access Security Code for Customer Managed Shipping
  required final pulumi.Input<DcAccessSecurityCodeResponse>
  dcAccessSecurityCode,

  /// Contains the list of secrets object for that device.
  required final pulumi.Input<List<DiskSecretResponse>> diskSecrets,

  /// Error while fetching the secrets.
  required final pulumi.Input<CloudErrorResponse> error,

  /// Used to indicate what type of job secrets object.
  /// Expected value is 'DataBoxCustomerDisk'.
  required final pulumi.Input<String> jobSecretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierAccountNumber': carrierAccountNumber,
      'dcAccessSecurityCode':
          pulumi.Input.mapInputValue<
            DcAccessSecurityCodeResponse,
            Map<String, dynamic>
          >(dcAccessSecurityCode, (value) => value.toMap()),
      'diskSecrets':
          pulumi.Input.mapInputValue<
            List<DiskSecretResponse>,
            List<Map<String, dynamic>>
          >(
            diskSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  DiskSecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      carrierAccountNumber: pulumi.decodeInput(
        map['carrierAccountNumber'],
        pulumi.decodeString,
      ),
      dcAccessSecurityCode: pulumi.decodeObjectInput(
        map['dcAccessSecurityCode'],
        DcAccessSecurityCodeResponse.fromMap,
      ),
      diskSecrets: pulumi.decodeInput(
        map['diskSecrets'],
        (value) => pulumi.decodeObjectList(value, DiskSecretResponse.fromMap),
      ),
      error: pulumi.decodeObjectInput(map['error'], CloudErrorResponse.fromMap),
      jobSecretsType: pulumi.decodeInput(
        map['jobSecretsType'],
        pulumi.decodeString,
      ),
    );
  }
}
