// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationSharePointConfigurationSourceConfiguration({
  /// Supported authentication type to authenticate and connect to your SharePoint site. Valid values: `OAUTH2_CLIENT_CREDENTIALS`, `OAUTH2_SHAREPOINT_APP_ONLY_CLIENT_CREDENTIALS`.
  required final pulumi.Input<String> authType,

  /// ARN of an AWS Secrets Manager secret that stores your authentication credentials for your SharePoint site. For more information on the key-value pairs that must be included in your secret, depending on your authentication type, see SharePoint connection configuration. Pattern: `^arn:aws(|-cn|-us-gov):secretsmanager:[a-z0-9-]{1,20}:([0-9]{12}|):secret:[a-zA-Z0-9!/_+=.@-]{1,512}$`.
  required final pulumi.Input<String> credentialsSecretArn,

  /// Domain of your SharePoint instance or site URL/URLs.
  required final pulumi.Input<String> domain,

  /// Supported host type, whether online/cloud or server/on-premises. Valid values: `ONLINE`.
  required final pulumi.Input<String> hostType,

  /// One or more SharePoint site URLs.
  required final pulumi.Input<List<String>> siteUrls,

  /// Identifier of your Microsoft 365 tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'credentialsSecretArn': credentialsSecretArn,
      'domain': domain,
      'hostType': hostType,
      'siteUrls': siteUrls,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      hostType: pulumi.decodeInput(map['hostType'], pulumi.decodeString),
      siteUrls: pulumi.decodeInput(
        map['siteUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
