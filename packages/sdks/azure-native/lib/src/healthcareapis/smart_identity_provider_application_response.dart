// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Application configured in the Identity Provider used to access FHIR resources.
class const SmartIdentityProviderApplicationResponse({
  /// The actions that are permitted to be performed on FHIR resources for the application.
  final pulumi.Input<List<String>?>? allowedDataActions,

  /// The audience that will be used to validate bearer tokens against the given authority.
  final pulumi.Input<String?>? audience,

  /// The application client id defined in the identity provider. This value will be used to validate bearer tokens against the given authority.
  final pulumi.Input<String?>? clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDataActions': ?allowedDataActions,
      'audience': ?audience,
      'clientId': ?clientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDataActions: pulumi.decodeOptionalInput(
        map['allowedDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
    );
  }
}
