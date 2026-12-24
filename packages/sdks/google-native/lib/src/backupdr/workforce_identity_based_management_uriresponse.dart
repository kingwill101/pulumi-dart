// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ManagementURI depending on the Workforce Identity i.e. either 1p or 3p.
class const WorkforceIdentityBasedManagementURIResponse({
  /// First party Management URI for Google Identities.
  required final pulumi.Input<String> firstPartyManagementUri,

  /// Third party Management URI for External Identity Providers.
  required final pulumi.Input<String> thirdPartyManagementUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstPartyManagementUri': firstPartyManagementUri,
      'thirdPartyManagementUri': thirdPartyManagementUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstPartyManagementUri: pulumi.decodeInput(
        map['firstPartyManagementUri'],
        pulumi.decodeString,
      ),
      thirdPartyManagementUri: pulumi.decodeInput(
        map['thirdPartyManagementUri'],
        pulumi.decodeString,
      ),
    );
  }
}
