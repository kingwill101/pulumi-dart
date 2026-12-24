// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_saml_provider_get_saml_provider_args_doc}
/// Arguments for getSamlProvider.
/// {@endtemplate}
/// {@macro pulumi_iam_get_saml_provider_get_saml_provider_args_doc}
class const GetSamlProviderArgs({
  /// ARN assigned by AWS for the provider.
  required final pulumi.Input<String> arn,

  /// Tags attached to the SAML provider.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
