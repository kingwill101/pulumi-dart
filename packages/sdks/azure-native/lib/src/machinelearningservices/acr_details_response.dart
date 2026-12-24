// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_created_acr_account_response.dart';

/// Details of ACR account to be used for the Registry
class const AcrDetailsResponse({
  /// Details of system created ACR account to be used for the Registry
  final pulumi.Input<SystemCreatedAcrAccountResponse?>? systemCreatedAcrAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemCreatedAcrAccount':
          ?pulumi.Input.mapOptionalInputValue<
            SystemCreatedAcrAccountResponse,
            Map<String, dynamic>
          >(systemCreatedAcrAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemCreatedAcrAccount: pulumi.decodeOptionalObjectInput(
        map['systemCreatedAcrAccount'],
        SystemCreatedAcrAccountResponse.fromMap,
      ),
    );
  }
}
