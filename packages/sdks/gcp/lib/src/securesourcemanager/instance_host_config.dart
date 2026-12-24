// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceHostConfig({
  /// (Output)
  /// API hostname.
  final pulumi.Input<String?>? api,

  /// (Output)
  /// Git HTTP hostname.
  final pulumi.Input<String?>? gitHttp,

  /// (Output)
  /// Git SSH hostname.
  final pulumi.Input<String?>? gitSsh,

  /// (Output)
  /// HTML hostname.
  final pulumi.Input<String?>? html,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': ?api,
      'gitHttp': ?gitHttp,
      'gitSsh': ?gitSsh,
      'html': ?html,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      gitHttp: pulumi.decodeOptionalInput(map['gitHttp'], pulumi.decodeString),
      gitSsh: pulumi.decodeOptionalInput(map['gitSsh'], pulumi.decodeString),
      html: pulumi.decodeOptionalInput(map['html'], pulumi.decodeString),
    );
  }
}
