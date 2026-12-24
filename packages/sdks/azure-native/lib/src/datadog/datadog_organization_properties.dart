// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the Datadog organization name. In the case of linking to existing organizations, Id, ApiKey, and Applicationkey is required as well.
class const DatadogOrganizationProperties({
  /// Api key associated to the Datadog organization.
  final pulumi.Input<String?>? apiKey,

  /// Application key associated to the Datadog organization.
  final pulumi.Input<String?>? applicationKey,

  /// The configuration which describes the state of cloud security posture management. This collects configuration information for all resources in a subscription and track conformance to industry benchmarks.
  final pulumi.Input<bool?>? cspm,

  /// The Id of the Enterprise App used for Single sign on.
  final pulumi.Input<String?>? enterpriseAppId,

  /// Id of the Datadog organization.
  final pulumi.Input<String?>? id,

  /// The auth code used to linking to an existing Datadog organization.
  final pulumi.Input<String?>? linkingAuthCode,

  /// The client_id from an existing in exchange for an auth token to link organization.
  final pulumi.Input<String?>? linkingClientId,

  /// Name of the Datadog organization.
  final pulumi.Input<String?>? name,

  /// The redirect URI for linking.
  final pulumi.Input<String?>? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'applicationKey': ?applicationKey,
      'cspm': ?cspm,
      'enterpriseAppId': ?enterpriseAppId,
      'id': ?id,
      'linkingAuthCode': ?linkingAuthCode,
      'linkingClientId': ?linkingClientId,
      'name': ?name,
      'redirectUri': ?redirectUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      applicationKey: pulumi.decodeOptionalInput(
        map['applicationKey'],
        pulumi.decodeString,
      ),
      cspm: pulumi.decodeOptionalInput(map['cspm'], pulumi.decodeBool),
      enterpriseAppId: pulumi.decodeOptionalInput(
        map['enterpriseAppId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      linkingAuthCode: pulumi.decodeOptionalInput(
        map['linkingAuthCode'],
        pulumi.decodeString,
      ),
      linkingClientId: pulumi.decodeOptionalInput(
        map['linkingClientId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redirectUri: pulumi.decodeOptionalInput(
        map['redirectUri'],
        pulumi.decodeString,
      ),
    );
  }
}
