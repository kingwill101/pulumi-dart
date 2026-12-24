// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorDatadogOrganization({
  /// Api key associated to the Datadog organization. Changing this forces a new Datadog Monitor to be created.
  required final pulumi.Input<String> apiKey,

  /// Application key associated to the Datadog organization. Changing this forces a new Datadog Monitor to be created.
  required final pulumi.Input<String> applicationKey,

  /// The ID of the enterprise_app. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? enterpriseAppId,

  /// The ID of the Datadog Monitor.
  final pulumi.Input<String?>? id,

  /// The auth code used to linking to an existing Datadog organization. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? linkingAuthCode,

  /// The ID of the linking_client. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? linkingClientId,

  /// The name of the user that will be associated with the Datadog Monitor. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? name,

  /// The redirect uri for linking. Changing this forces a new Datadog Monitor to be created.
  final pulumi.Input<String?>? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'applicationKey': applicationKey,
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
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      applicationKey: pulumi.decodeInput(
        map['applicationKey'],
        pulumi.decodeString,
      ),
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
