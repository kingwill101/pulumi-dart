// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppServiceAuthSettingsTwitter({
  /// The consumer key of the Twitter app used for login
  required final pulumi.Input<String> consumerKey,

  /// The consumer secret of the Twitter app used for login.
  required final pulumi.Input<String> consumerSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerKey': consumerKey,
      'consumerSecret': consumerSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerKey: pulumi.decodeInput(map['consumerKey'], pulumi.decodeString),
      consumerSecret: pulumi.decodeInput(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
