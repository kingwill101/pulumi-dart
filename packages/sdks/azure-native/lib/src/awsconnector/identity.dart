// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oidc.dart';

/// Definition of Identity
class const Identity({
  /// &lt;p&gt;An object representing the &lt;a href='https://openid.net/connect/'&gt;OpenID Connect&lt;/a&gt; identity provider information.&lt;/p&gt;
  final pulumi.Input<OIDC?>? oidc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oidc': ?pulumi.Input.mapOptionalInputValue<OIDC, Map<String, dynamic>>(
        oidc,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oidc: pulumi.decodeOptionalObjectInput(map['oidc'], OIDC.fromMap),
    );
  }
}
