// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SAMLIdp
class const SAMLIdpResponse({
  /// &lt;p&gt;The unique entity ID of the application in the SAML identity provider.&lt;/p&gt;
  final pulumi.Input<String?>? entityId,

  /// &lt;p&gt;The metadata of the SAML application, in XML format.&lt;/p&gt;
  final pulumi.Input<String?>? metadataContent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityId': ?entityId,
      'metadataContent': ?metadataContent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      metadataContent: pulumi.decodeOptionalInput(
        map['metadataContent'],
        pulumi.decodeString,
      ),
    );
  }
}
