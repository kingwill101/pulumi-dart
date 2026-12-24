// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAuthConfigSshPublicKeySshClientCertPass({
  /// The resource name of the secret version in the format,
  /// format as: projects/*/secrets/*/versions/*.
  ///
  /// &lt;a name="nestedAuthConfigOauth2AuthCodeFlow"&gt;&lt;/a&gt;The `oauth2AuthCodeFlow` block supports:
  required final pulumi.Input<String> secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretVersion': secretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
