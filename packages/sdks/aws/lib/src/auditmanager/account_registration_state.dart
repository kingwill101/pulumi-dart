// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountRegistration resources.
class const AccountRegistrationState({
  /// Identifier for the delegated administrator account.
  final pulumi.Input<String?>? delegatedAdminAccount,

  /// Flag to deregister AuditManager in the account upon destruction. Defaults to `false` (ie. AuditManager will remain active in the account, even if this resource is removed).
  final pulumi.Input<bool?>? deregisterOnDestroy,

  /// KMS key identifier.
  final pulumi.Input<String?>? kmsKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the account registration request.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegatedAdminAccount': ?delegatedAdminAccount,
      'deregisterOnDestroy': ?deregisterOnDestroy,
      'kmsKey': ?kmsKey,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegatedAdminAccount: pulumi.decodeOptionalInput(
        map['delegatedAdminAccount'],
        pulumi.decodeString,
      ),
      deregisterOnDestroy: pulumi.decodeOptionalInput(
        map['deregisterOnDestroy'],
        pulumi.decodeBool,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
