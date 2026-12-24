// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_type_enum_value_response.dart';
import 'server_type_enum_value_response.dart';

/// Definition of awsCodeBuildSourceCredentialsInfo
class const AwsCodeBuildSourceCredentialsInfoPropertiesResponse({
  /// &lt;p&gt; The Amazon Resource Name (ARN) of the token. &lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt; The type of authentication used by the credentials. Valid options are OAUTH, BASIC_AUTH, PERSONAL_ACCESS_TOKEN, or CODECONNECTIONS. &lt;/p&gt;
  final pulumi.Input<AuthTypeEnumValueResponse?>? authType,

  /// &lt;p&gt;The connection ARN if your serverType type is GITLAB or GITLAB_SELF_MANAGED and your authType is CODECONNECTIONS.&lt;/p&gt;
  final pulumi.Input<String?>? resource,

  /// &lt;p&gt; The type of source provider. The valid options are GITHUB, GITHUB_ENTERPRISE, GITLAB, GITLAB_SELF_MANAGED, or BITBUCKET. &lt;/p&gt;
  final pulumi.Input<ServerTypeEnumValueResponse?>? serverType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthTypeEnumValueResponse,
            Map<String, dynamic>
          >(authType, (value) => value.toMap()),
      'resource': ?resource,
      'serverType':
          ?pulumi.Input.mapOptionalInputValue<
            ServerTypeEnumValueResponse,
            Map<String, dynamic>
          >(serverType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptionalObjectInput(
        map['authType'],
        AuthTypeEnumValueResponse.fromMap,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      serverType: pulumi.decodeOptionalObjectInput(
        map['serverType'],
        ServerTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
