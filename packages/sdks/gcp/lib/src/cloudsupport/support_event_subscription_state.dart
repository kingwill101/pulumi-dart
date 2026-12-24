// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SupportEventSubscription resources.
class const SupportEventSubscriptionState({
  /// The time at which the subscription was created.
  final pulumi.Input<String?>? createTime,

  /// The time at which the subscription was deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Reason why subscription is failing. State of subscription
  /// must be FAILING in order for this to have a value.
  /// Possible values:
  /// PERMISSION_DENIED
  /// TOPIC_NOT_FOUND
  /// OTHER
  final pulumi.Input<String?>? failureReason,

  /// Identifier. The resource name of the support event subscription.
  final pulumi.Input<String?>? name,

  /// The organization ID for the support event subscription.
  final pulumi.Input<String?>? organization,

  /// The name of the Pub/Sub topic to publish notifications to.
  /// Format: projects/{project}/topics/{topic}
  final pulumi.Input<String?>? pubSubTopic,

  /// The time at which the subscription will be purged.
  final pulumi.Input<String?>? purgeTime,

  /// The state of the subscription.
  /// Possible values:
  /// WORKING
  /// FAILING
  /// DELETED
  final pulumi.Input<String?>? state,

  /// The time at which the subscription was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'failureReason': ?failureReason,
      'name': ?name,
      'organization': ?organization,
      'pubSubTopic': ?pubSubTopic,
      'purgeTime': ?purgeTime,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      pubSubTopic: pulumi.decodeOptionalInput(
        map['pubSubTopic'],
        pulumi.decodeString,
      ),
      purgeTime: pulumi.decodeOptionalInput(
        map['purgeTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
