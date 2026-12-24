// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_account.dart';

/// PrincipalInfo represents an Identity oneof.
class const PrincipalInfo({
  /// A GCP service account.
  final pulumi.Input<ServiceAccount?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccount.fromMap,
      ),
    );
  }
}
