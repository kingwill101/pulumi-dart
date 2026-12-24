// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BindingAuthProviderBinding({
  /// The resource name of the target auth provider.
  required final pulumi.Input<String> authProvider,

  /// The continue URI of the auth provider.
  final pulumi.Input<String?>? continueUri,

  /// The list of OAuth2 scopes of the auth provider.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProvider': authProvider,
      'continueUri': ?continueUri,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProvider: pulumi.decodeInput(
        map['authProvider'],
        pulumi.decodeString,
      ),
      continueUri: pulumi.decodeOptionalInput(
        map['continueUri'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
