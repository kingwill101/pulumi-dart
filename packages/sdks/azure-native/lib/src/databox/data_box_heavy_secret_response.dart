// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_credential_details_response.dart';
import 'appliance_network_configuration_response.dart';

/// The secrets related to a databox heavy.
class const DataBoxHeavySecretResponse({
  /// Per account level access credentials.
  required final pulumi.Input<List<AccountCredentialDetailsResponse>>
  accountCredentialDetails,

  /// Password for out of the box experience on device.
  required final pulumi.Input<String> devicePassword,

  /// Serial number of the assigned device.
  required final pulumi.Input<String> deviceSerialNumber,

  /// The base 64 encoded public key to authenticate with the device
  required final pulumi.Input<String> encodedValidationCertPubKey,

  /// Network configuration of the appliance.
  required final pulumi.Input<List<ApplianceNetworkConfigurationResponse>>
  networkConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountCredentialDetails':
          pulumi.Input.mapInputValue<
            List<AccountCredentialDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            accountCredentialDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AccountCredentialDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'devicePassword': devicePassword,
      'deviceSerialNumber': deviceSerialNumber,
      'encodedValidationCertPubKey': encodedValidationCertPubKey,
      'networkConfigurations':
          pulumi.Input.mapInputValue<
            List<ApplianceNetworkConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplianceNetworkConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountCredentialDetails: pulumi.decodeInput(
        map['accountCredentialDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountCredentialDetailsResponse.fromMap,
        ),
      ),
      devicePassword: pulumi.decodeInput(
        map['devicePassword'],
        pulumi.decodeString,
      ),
      deviceSerialNumber: pulumi.decodeInput(
        map['deviceSerialNumber'],
        pulumi.decodeString,
      ),
      encodedValidationCertPubKey: pulumi.decodeInput(
        map['encodedValidationCertPubKey'],
        pulumi.decodeString,
      ),
      networkConfigurations: pulumi.decodeInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplianceNetworkConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
