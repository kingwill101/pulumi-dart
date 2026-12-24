// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the user's elastic account.
class const ElasticCloudUserResponse({
  /// Elastic cloud default dashboard sso URL of the Elastic user account.
  required final pulumi.Input<String> elasticCloudSsoDefaultUrl,

  /// Email of the Elastic User Account.
  required final pulumi.Input<String> emailAddress,

  /// User Id of the elastic account of the User.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticCloudSsoDefaultUrl': elasticCloudSsoDefaultUrl,
      'emailAddress': emailAddress,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticCloudSsoDefaultUrl: pulumi.decodeInput(
        map['elasticCloudSsoDefaultUrl'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
