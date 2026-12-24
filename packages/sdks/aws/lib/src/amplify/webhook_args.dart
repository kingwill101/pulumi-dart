// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_amplify_webhook_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_amplify_webhook_webhook_args_doc}
class const WebhookArgs({
  /// Unique ID for an Amplify app.
  required final pulumi.Input<String> appId,

  /// Name for a branch that is part of the Amplify app.
  required final pulumi.Input<String> branchName,

  /// Description for a webhook.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'branchName': branchName,
      'description': ?description,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
