// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1beta1_get_inbound_saml_sso_profile_cloudidentity_v1beta1_args_doc}
/// Arguments for getInboundSamlSsoProfile.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_get_inbound_saml_sso_profile_cloudidentity_v1beta1_args_doc}
class const GetInboundSamlSsoProfileCloudidentityV1beta1Args({
  required final pulumi.Input<String> inboundSamlSsoProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundSamlSsoProfileId': inboundSamlSsoProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundSamlSsoProfileId: pulumi.decodeInput(
        map['inboundSamlSsoProfileId'],
        pulumi.decodeString,
      ),
    );
  }
}
