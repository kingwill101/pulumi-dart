// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_policy_get_policy_args_doc}
/// Arguments for getPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_get_policy_get_policy_args_doc}
class const GetPolicyArgs({
  /// Specifies the id of the storage account to retrieve the management policy for.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageAccountId': storageAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
