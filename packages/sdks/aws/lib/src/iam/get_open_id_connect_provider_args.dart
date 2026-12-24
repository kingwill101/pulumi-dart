// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_open_id_connect_provider_get_open_id_connect_provider_args_doc}
/// Arguments for getOpenIdConnectProvider.
/// {@endtemplate}
/// {@macro pulumi_iam_get_open_id_connect_provider_get_open_id_connect_provider_args_doc}
class const GetOpenIdConnectProviderArgs({
  /// ARN of the OpenID Connect provider.
  final pulumi.Input<String?>? arn,

  /// Map of resource tags for the IAM OIDC provider.
  final pulumi.Input<Map<String, String>?>? tags,

  /// URL of the OpenID Connect provider.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn, 'tags': ?tags, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
