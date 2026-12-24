// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant({
  /// A list tenant IDs. Can only be specified if `membershipKind` is `enumerated`.
  final pulumi.Input<List<String>?>? members,

  /// The external tenant membership kind. Possible values are: `all`, `enumerated`, `unknownFutureValue`.
  required final pulumi.Input<String> membershipKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'members': ?members,
      'membershipKind': membershipKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      membershipKind: pulumi.decodeInput(
        map['membershipKind'],
        pulumi.decodeString,
      ),
    );
  }
}
