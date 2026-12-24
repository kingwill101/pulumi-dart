// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Facebook page for Facebook channel registration
class const FacebookPageResponse({
  /// Facebook application access token. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String?>? accessToken,

  /// Page id
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessToken': ?accessToken, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
