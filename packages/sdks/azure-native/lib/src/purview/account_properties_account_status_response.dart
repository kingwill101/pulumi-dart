// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_status_error_details_response.dart';

/// Gets or sets the status of the account.
class const AccountPropertiesAccountStatusResponse({
  /// Gets the account status code.
  required final pulumi.Input<String> accountProvisioningState,

  /// Gets the account error details.
  required final pulumi.Input<AccountStatusErrorDetailsResponse> errorDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountProvisioningState': accountProvisioningState,
      'errorDetails':
          pulumi.Input.mapInputValue<
            AccountStatusErrorDetailsResponse,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountProvisioningState: pulumi.decodeInput(
        map['accountProvisioningState'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        AccountStatusErrorDetailsResponse.fromMap,
      ),
    );
  }
}
