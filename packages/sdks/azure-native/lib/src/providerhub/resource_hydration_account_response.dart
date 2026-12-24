// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceHydrationAccountResponse({
  /// The account name.
  final pulumi.Input<String?>? accountName,

  /// The encrypted key.
  final pulumi.Input<String?>? encryptedKey,

  /// The max child resource consistency job limit.
  final pulumi.Input<double?>? maxChildResourceConsistencyJobLimit,

  /// The subscription id.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'encryptedKey': ?encryptedKey,
      'maxChildResourceConsistencyJobLimit':
          ?maxChildResourceConsistencyJobLimit,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      encryptedKey: pulumi.decodeOptionalInput(
        map['encryptedKey'],
        pulumi.decodeString,
      ),
      maxChildResourceConsistencyJobLimit: pulumi.decodeOptionalInput(
        map['maxChildResourceConsistencyJobLimit'],
        pulumi.decodeNumber,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
