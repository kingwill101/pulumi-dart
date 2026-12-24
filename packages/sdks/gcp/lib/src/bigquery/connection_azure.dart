// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAzure({
  /// (Output)
  /// The name of the Azure Active Directory Application.
  final pulumi.Input<String?>? application,

  /// (Output)
  /// The client id of the Azure Active Directory Application.
  final pulumi.Input<String?>? clientId,

  /// The id of customer's directory that host the data.
  required final pulumi.Input<String> customerTenantId,

  /// The Azure Application (client) ID where the federated credentials will be hosted.
  final pulumi.Input<String?>? federatedApplicationClientId,

  /// (Output)
  /// A unique Google-owned and Google-generated identity for the Connection. This identity will be used to access the user's Azure Active Directory Application.
  final pulumi.Input<String?>? identity,

  /// (Output)
  /// The object id of the Azure Active Directory Application.
  final pulumi.Input<String?>? objectId,

  /// (Output)
  /// The URL user will be redirected to after granting consent during connection setup.
  final pulumi.Input<String?>? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application': ?application,
      'clientId': ?clientId,
      'customerTenantId': customerTenantId,
      'federatedApplicationClientId': ?federatedApplicationClientId,
      'identity': ?identity,
      'objectId': ?objectId,
      'redirectUri': ?redirectUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeOptionalInput(
        map['application'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      customerTenantId: pulumi.decodeInput(
        map['customerTenantId'],
        pulumi.decodeString,
      ),
      federatedApplicationClientId: pulumi.decodeOptionalInput(
        map['federatedApplicationClientId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      redirectUri: pulumi.decodeOptionalInput(
        map['redirectUri'],
        pulumi.decodeString,
      ),
    );
  }
}
