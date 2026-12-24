// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_account_response.dart';

/// PrincipalInfo represents an Identity oneof.
class const PrincipalInfoResponse({
  /// A GCP service account.
  required final pulumi.Input<ServiceAccountResponse> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount':
          pulumi.Input.mapInputValue<
            ServiceAccountResponse,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeObjectInput(
        map['serviceAccount'],
        ServiceAccountResponse.fromMap,
      ),
    );
  }
}
