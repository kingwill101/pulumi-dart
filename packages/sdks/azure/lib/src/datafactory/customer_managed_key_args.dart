// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_customer_managed_key_customer_managed_key_args_doc}
/// The set of arguments for CustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_datafactory_customer_managed_key_customer_managed_key_args_doc}
class const CustomerManagedKeyArgs({
  /// The ID the of the Customer Managed Key to associate with the Data Factory.
  required final pulumi.Input<String> customerManagedKeyId,

  /// The ID of the Data Factory Resource the Customer Managed Key will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataFactoryId,

  /// The User Assigned Identity ID that will be used to access Key Vaults that contain the encryption keys.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyId': customerManagedKeyId,
      'dataFactoryId': dataFactoryId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyId: pulumi.decodeInput(
        map['customerManagedKeyId'],
        pulumi.decodeString,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
