// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePrivateConfigCustomHostConfig({
  /// API hostname.
  required final pulumi.Input<String> api,

  /// Git HTTP hostname.
  required final pulumi.Input<String> gitHttp,

  /// Git SSH hostname.
  required final pulumi.Input<String> gitSsh,

  /// HTML hostname.
  required final pulumi.Input<String> html,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': api,
      'gitHttp': gitHttp,
      'gitSsh': gitSsh,
      'html': html,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeInput(map['api'], pulumi.decodeString),
      gitHttp: pulumi.decodeInput(map['gitHttp'], pulumi.decodeString),
      gitSsh: pulumi.decodeInput(map['gitSsh'], pulumi.decodeString),
      html: pulumi.decodeInput(map['html'], pulumi.decodeString),
    );
  }
}
