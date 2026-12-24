// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_action_enum_value_response.dart';

/// Definition of UserPoolConfig
class const UserPoolConfigResponse({
  /// &lt;p&gt;A regular expression for validating the incoming Amazon Cognito user pool app client ID. If this value isn't set, no filtering is applied.&lt;/p&gt;
  final pulumi.Input<String?>? appIdClientRegex,

  /// &lt;p&gt;The Amazon Web Services Region in which the user pool was created.&lt;/p&gt;
  final pulumi.Input<String?>? awsRegion,

  /// &lt;p&gt;The action that you want your GraphQL API to take when a request that uses Amazon Cognito user pool authentication doesn't match the Amazon Cognito user pool configuration.&lt;/p&gt;
  final pulumi.Input<DefaultActionEnumValueResponse?>? defaultAction,

  /// &lt;p&gt;The user pool ID.&lt;/p&gt;
  final pulumi.Input<String?>? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIdClientRegex': ?appIdClientRegex,
      'awsRegion': ?awsRegion,
      'defaultAction':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultActionEnumValueResponse,
            Map<String, dynamic>
          >(defaultAction, (value) => value.toMap()),
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appIdClientRegex: pulumi.decodeOptionalInput(
        map['appIdClientRegex'],
        pulumi.decodeString,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptionalObjectInput(
        map['defaultAction'],
        DefaultActionEnumValueResponse.fromMap,
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
