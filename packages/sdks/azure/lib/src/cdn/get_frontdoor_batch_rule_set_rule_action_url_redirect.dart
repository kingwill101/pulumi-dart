// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorBatchRuleSetRuleActionUrlRedirect({
  /// The destination fragment for the redirect action.
  required final pulumi.Input<String> destinationFragment,

  /// The destination host name for the redirect action.
  required final pulumi.Input<String> destinationHostName,

  /// The destination path for the rewrite action.
  required final pulumi.Input<String> destinationPath,

  /// One or more `queryString` blocks as defined below.
  required final pulumi.Input<String> queryString,

  /// The redirect protocol for the redirect action.
  required final pulumi.Input<String> redirectProtocol,

  /// The redirect type for the redirect action.
  required final pulumi.Input<String> redirectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFragment': destinationFragment,
      'destinationHostName': destinationHostName,
      'destinationPath': destinationPath,
      'queryString': queryString,
      'redirectProtocol': redirectProtocol,
      'redirectType': redirectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFragment: pulumi.decodeInput(
        map['destinationFragment'],
        pulumi.decodeString,
      ),
      destinationHostName: pulumi.decodeInput(
        map['destinationHostName'],
        pulumi.decodeString,
      ),
      destinationPath: pulumi.decodeInput(
        map['destinationPath'],
        pulumi.decodeString,
      ),
      queryString: pulumi.decodeInput(map['queryString'], pulumi.decodeString),
      redirectProtocol: pulumi.decodeInput(
        map['redirectProtocol'],
        pulumi.decodeString,
      ),
      redirectType: pulumi.decodeInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
    );
  }
}
