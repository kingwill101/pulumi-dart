// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_execution_identity_service_account.dart';

class const DatascanExecutionIdentity({
  /// The Dataplex service agent associated with the user's project.
  final pulumi.Input<Map<String, dynamic>?>? dataplexServiceAgent,

  /// Service account to use to execute a datascan.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionIdentityServiceAccount?>? serviceAccount,

  /// The credential of the calling user. Supports only ONE_TIME trigger type.
  final pulumi.Input<Map<String, dynamic>?>? userCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexServiceAgent': ?dataplexServiceAgent,
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionIdentityServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'userCredential': ?userCredential,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexServiceAgent: pulumi.decodeOptionalInput(
        map['dataplexServiceAgent'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        DatascanExecutionIdentityServiceAccount.fromMap,
      ),
      userCredential: pulumi.decodeOptionalInput(
        map['userCredential'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
