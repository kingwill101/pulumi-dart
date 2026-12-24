// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_credential_details_response.dart';

/// Credential details of the account.
class const AccountCredentialDetailsResponse({
  /// Connection string of the account endpoint to use the account as a storage endpoint on the device.
  required final pulumi.Input<String> accountConnectionString,

  /// Name of the account.
  required final pulumi.Input<String> accountName,

  /// Type of the account.
  required final pulumi.Input<String> dataAccountType,

  /// Per share level unencrypted access credentials.
  required final pulumi.Input<List<ShareCredentialDetailsResponse>>
  shareCredentialDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountConnectionString': accountConnectionString,
      'accountName': accountName,
      'dataAccountType': dataAccountType,
      'shareCredentialDetails':
          pulumi.Input.mapInputValue<
            List<ShareCredentialDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            shareCredentialDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ShareCredentialDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountConnectionString: pulumi.decodeInput(
        map['accountConnectionString'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataAccountType: pulumi.decodeInput(
        map['dataAccountType'],
        pulumi.decodeString,
      ),
      shareCredentialDetails: pulumi.decodeInput(
        map['shareCredentialDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ShareCredentialDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
