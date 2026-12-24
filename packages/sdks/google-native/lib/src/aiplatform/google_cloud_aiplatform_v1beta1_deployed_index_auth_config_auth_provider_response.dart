// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for an authentication provider, including support for [JSON Web Token (JWT)](https://tools.ietf.org/html/draft-ietf-oauth-json-web-token-32).
class const GoogleCloudAiplatformV1beta1DeployedIndexAuthConfigAuthProviderResponse({
  /// A list of allowed JWT issuers. Each entry must be a valid Google service account, in the following format: `service-account-name@project-id.iam.gserviceaccount.com`
  required final pulumi.Input<List<String>> allowedIssuers,

  /// The list of JWT [audiences](https://tools.ietf.org/html/draft-ietf-oauth-json-web-token-32#section-4.1.3). that are allowed to access. A JWT containing any of these audiences will be accepted.
  required final pulumi.Input<List<String>> audiences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIssuers': allowedIssuers,
      'audiences': audiences,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIssuers: pulumi.decodeInput(
        map['allowedIssuers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
