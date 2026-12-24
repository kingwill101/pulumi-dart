// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecIngressRuleRedirect({
  /// The authority/host to redirect to. This can be a hostname or IP address.
  final pulumi.Input<String?>? authority,

  /// The port to redirect to.
  final pulumi.Input<int?>? port,

  /// The redirect code to use. Supported values are `300`, `301`, `302`, `303`, `304`, `307`, `308`.
  final pulumi.Input<int?>? redirectCode,

  /// The scheme to redirect to. Supported values are `http` or `https`
  final pulumi.Input<String?>? scheme,

  /// An optional URI path to redirect to.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': ?authority,
      'port': ?port,
      'redirectCode': ?redirectCode,
      'scheme': ?scheme,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      redirectCode: pulumi.decodeOptionalInput(
        map['redirectCode'],
        pulumi.decodeInt,
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
