// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the Azure Active Directory login flow.
class const AzureActiveDirectoryLoginResponse({
  /// &lt;code&gt;true&lt;/code&gt; if the www-authenticate provider should be omitted from the request; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? disableWWWAuthenticate,

  /// Login parameters to send to the OpenID Connect authorization endpoint when
  /// a user logs in. Each parameter must be in the form "key=value".
  final pulumi.Input<List<String>?>? loginParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableWWWAuthenticate': ?disableWWWAuthenticate,
      'loginParameters': ?loginParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableWWWAuthenticate: pulumi.decodeOptionalInput(
        map['disableWWWAuthenticate'],
        pulumi.decodeBool,
      ),
      loginParameters: pulumi.decodeOptionalInput(
        map['loginParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
