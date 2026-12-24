// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainSamlOptionsSamlOptionsIdp({
  /// The unique Entity ID of the application in SAML Identity Provider.
  required final pulumi.Input<String> entityId,

  /// The Metadata of the SAML application in XML format.
  required final pulumi.Input<String> metadataContent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityId': entityId,
      'metadataContent': metadataContent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      metadataContent: pulumi.decodeInput(
        map['metadataContent'],
        pulumi.decodeString,
      ),
    );
  }
}
