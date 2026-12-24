// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DelegatedAdminAccount resources.
class const DelegatedAdminAccountState({
  /// Account to enable as delegated admin account.
  final pulumi.Input<String?>? accountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of this delegated admin account.
  final pulumi.Input<String?>? relationshipStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'region': ?region,
      'relationshipStatus': ?relationshipStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationshipStatus: pulumi.decodeOptionalInput(
        map['relationshipStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
