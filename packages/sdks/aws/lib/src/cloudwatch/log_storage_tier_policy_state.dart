// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LogStorageTierPolicy resources.
class const LogStorageTierPolicyState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Storage tier to set for the account. Valid values are `STANDARD` or `INTELLIGENT_TIERING`.
  final pulumi.Input<String?>? storageTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'storageTier': ?storageTier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageTier: pulumi.decodeOptionalInput(
        map['storageTier'],
        pulumi.decodeString,
      ),
    );
  }
}
