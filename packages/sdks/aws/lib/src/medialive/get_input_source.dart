// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInputSource({
  /// Key used to extract the password from EC2 Parameter store.
  required final pulumi.Input<String> passwordParam,

  /// URL where the stream is pulled from.
  required final pulumi.Input<String> url,

  /// Username for the input source.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordParam': passwordParam,
      'url': url,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordParam: pulumi.decodeInput(
        map['passwordParam'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
