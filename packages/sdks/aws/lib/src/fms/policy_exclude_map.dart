// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyExcludeMap({
  /// List of AWS Organization member accounts to exclude from this AWS FMS Policy.
  final pulumi.Input<List<String>?>? accounts,

  /// List of IDs of the AWS Organizational Units to exclude from this AWS FMS Policy. Specifying an OU is equivalent to specifying all accounts in the OU and in any of its child OUs, including any child OUs and accounts that are added at a later time.
  final pulumi.Input<List<String>?>? orgunits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accounts': ?accounts, 'orgunits': ?orgunits};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orgunits: pulumi.decodeOptionalInput(
        map['orgunits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
