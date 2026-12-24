// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to Single Sign On Resource
class const SingleSignOnPropertiesV2Response({
  /// List of AAD domains fetched from Microsoft Graph for user.
  final pulumi.Input<List<String>?>? aadDomains,

  /// AAD enterprise application Id used to setup SSO
  final pulumi.Input<String?>? enterpriseAppId,

  /// State of the Single Sign On for the resource
  final pulumi.Input<String?>? state,

  /// Type of Single Sign-On mechanism being used
  required final pulumi.Input<String> type,

  /// URL for SSO to be used by the partner to redirect the user to their system
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadDomains': ?aadDomains,
      'enterpriseAppId': ?enterpriseAppId,
      'state': ?state,
      'type': type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadDomains: pulumi.decodeOptionalInput(
        map['aadDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enterpriseAppId: pulumi.decodeOptionalInput(
        map['enterpriseAppId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
