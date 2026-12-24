// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details.dart';
import 'feed_failure_details.dart';

/// {@template pulumi_chronicle_feed_feed_args_doc}
/// The set of arguments for Feed.
/// {@endtemplate}
/// {@macro pulumi_chronicle_feed_feed_args_doc}
class const FeedArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Additional details of the feed, these details are dynamic and will be
  /// different for each of the feeds.
  /// Structure is documented below.
  final pulumi.Input<FeedDetails?>? details,

  /// Customer-provided feed name.
  final pulumi.Input<String?>? displayName,

  /// Whether the feed is enabled.
  final pulumi.Input<bool?>? enabled,

  /// FeedFailureDetails contains details about the errors thrown by chronicle for
  /// the feeds. These are user visible details. These details help user identify
  /// the root cause and take appropriate action for the feed errors.
  /// NEXT TAG: 5
  /// Structure is documented below.
  final pulumi.Input<FeedFailureDetails?>? failureDetails,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? feed,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'displayName': ?displayName,
      'enabled': ?enabled,
      'failureDetails':
          ?pulumi.Input.mapOptionalInputValue<
            FeedFailureDetails,
            Map<String, dynamic>
          >(failureDetails, (value) => value.toMap()),
      'feed': ?feed,
      'instance': instance,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        FeedDetails.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      failureDetails: pulumi.decodeOptionalObjectInput(
        map['failureDetails'],
        FeedFailureDetails.fromMap,
      ),
      feed: pulumi.decodeOptionalInput(map['feed'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
