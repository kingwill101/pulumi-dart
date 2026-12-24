// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_type_enum_value.dart';
import 'server_type_enum_value.dart';

/// Definition of awsCodeBuildSourceCredentialsInfo
class const AwsCodeBuildSourceCredentialsInfoProperties({
  /// &lt;p&gt; The Amazon Resource Name (ARN) of the token. &lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt; The type of authentication used by the credentials. Valid options are OAUTH, BASIC_AUTH, PERSONAL_ACCESS_TOKEN, or CODECONNECTIONS. &lt;/p&gt;
  final pulumi.Input<AuthTypeEnumValue?>? authType,

  /// &lt;p&gt;The connection ARN if your serverType type is GITLAB or GITLAB_SELF_MANAGED and your authType is CODECONNECTIONS.&lt;/p&gt;
  final pulumi.Input<String?>? resource,

  /// &lt;p&gt; The type of source provider. The valid options are GITHUB, GITHUB_ENTERPRISE, GITLAB, GITLAB_SELF_MANAGED, or BITBUCKET. &lt;/p&gt;
  final pulumi.Input<ServerTypeEnumValue?>? serverType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthTypeEnumValue,
            Map<String, dynamic>
          >(authType, (value) => value.toMap()),
      'resource': ?resource,
      'serverType':
          ?pulumi.Input.mapOptionalInputValue<
            ServerTypeEnumValue,
            Map<String, dynamic>
          >(serverType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptionalObjectInput(
        map['authType'],
        AuthTypeEnumValue.fromMap,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      serverType: pulumi.decodeOptionalObjectInput(
        map['serverType'],
        ServerTypeEnumValue.fromMap,
      ),
    );
  }
}
