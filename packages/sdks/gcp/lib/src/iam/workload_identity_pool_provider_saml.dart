// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadIdentityPoolProviderSaml({
  /// SAML Identity provider configuration metadata xml doc.
  ///
  /// &lt;a name="nestedX509"&gt;&lt;/a&gt;The `x509` block supports:
  required final pulumi.Input<String> idpMetadataXml,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idpMetadataXml': idpMetadataXml};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpMetadataXml: pulumi.decodeInput(
        map['idpMetadataXml'],
        pulumi.decodeString,
      ),
    );
  }
}
