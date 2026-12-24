// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOpenIdConnectProvider.
class const GetOpenIdConnectProviderResult({
  final String? arn,

  /// List of client IDs (also known as audiences). When a mobile or web app registers with an OpenID Connect provider, they establish a value that identifies the application. (This is the value that's sent as the clientId parameter on OAuth requests.)
  final List<String>? clientIdLists,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Map of resource tags for the IAM OIDC provider.
  final Map<String, String>? tags,

  /// List of server certificate thumbprints for the OpenID Connect (OIDC) identity provider's server certificate(s).
  final List<String>? thumbprintLists,
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clientIdLists': ?clientIdLists,
      'id': ?id,
      'tags': ?tags,
      'thumbprintLists': ?thumbprintLists,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      clientIdLists: pulumi.decodeOptional(
        map['clientIdLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprintLists: pulumi.decodeOptional(
        map['thumbprintLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
