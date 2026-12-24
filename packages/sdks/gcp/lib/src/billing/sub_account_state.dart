// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SubAccount resources.
class const SubAccountState({
  /// The billing account id.
  final pulumi.Input<String?>? billingAccountId,

  /// If set to "RENAME_ON_DESTROY" the billing account displayName
  /// will be changed to "Destroyed" along with a timestamp.  If set to "" this will not occur.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", the command will behave as if set to "".
  ///
  /// Possible values: RENAME_ON_DESTROY, PREVENT, ABANDON, DELETE.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the billing account.
  final pulumi.Input<String?>? displayName,

  /// The name of the master billing account that the subaccount
  /// will be created under in the form `{billing_account_id}` or `billingAccounts/{billing_account_id}`.
  final pulumi.Input<String?>? masterBillingAccount,

  /// The resource name of the billing account in the form `billingAccounts/{billing_account_id}`.
  final pulumi.Input<String?>? name,

  /// `true` if the billing account is open, `false` if the billing account is closed.
  final pulumi.Input<bool?>? open,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': ?billingAccountId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'masterBillingAccount': ?masterBillingAccount,
      'name': ?name,
      'open': ?open,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeOptionalInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      masterBillingAccount: pulumi.decodeOptionalInput(
        map['masterBillingAccount'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      open: pulumi.decodeOptionalInput(map['open'], pulumi.decodeBool),
    );
  }
}
