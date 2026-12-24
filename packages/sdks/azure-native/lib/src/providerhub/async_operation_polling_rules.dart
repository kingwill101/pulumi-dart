// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AsyncOperationPollingRules({
  /// The additional options.
  final pulumi.Input<dynamic>? additionalOptions,

  /// The authorization actions.
  final pulumi.Input<List<String>?>? authorizationActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOptions': ?additionalOptions,
      'authorizationActions': ?authorizationActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOptions: pulumi.decodeOptionalInput(
        map['additionalOptions'],
        (value) => value,
      ),
      authorizationActions: pulumi.decodeOptionalInput(
        map['authorizationActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
