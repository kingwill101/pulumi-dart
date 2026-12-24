// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriberNotificationConfigurationHttpsNotificationConfiguration({
  /// The API key name for the notification subscription.
  final pulumi.Input<String?>? authorizationApiKeyName,

  /// The API key value for the notification subscription.
  final pulumi.Input<String?>? authorizationApiKeyValue,

  /// The subscription endpoint in Security Lake.
  /// If you prefer notification with an HTTPS endpoint, populate this field.
  required final pulumi.Input<String> endpoint,

  /// The HTTP method used for the notification subscription.
  /// Valid values are `POST` and `PUT`.
  final pulumi.Input<String?>? httpMethod,

  /// ARN of the EventBridge API destinations IAM role that you created.
  /// For more information about ARNs and how to use them in policies, see Managing data access and AWS Managed Policies in the Amazon Security Lake User Guide.
  required final pulumi.Input<String> targetRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationApiKeyName': ?authorizationApiKeyName,
      'authorizationApiKeyValue': ?authorizationApiKeyValue,
      'endpoint': endpoint,
      'httpMethod': ?httpMethod,
      'targetRoleArn': targetRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationApiKeyName: pulumi.decodeOptionalInput(
        map['authorizationApiKeyName'],
        pulumi.decodeString,
      ),
      authorizationApiKeyValue: pulumi.decodeOptionalInput(
        map['authorizationApiKeyValue'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      targetRoleArn: pulumi.decodeInput(
        map['targetRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
