// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details.dart';
import 'feed_failure_details.dart';

/// Input properties used for looking up and filtering Feed resources.
class const FeedState({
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

  /// Details about the most recent failure when feed state is FAILED.
  final pulumi.Input<String?>? failureMsg,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? feed,

  /// Output only. The service account used by Chronicle to ingest data from Cloud Storage. This is only available when the feed source type is GOOGLE_CLOUD_STORAGE_EVENT_DRIVEN or GOOGLE_CLOUD_STORAGE.
  final pulumi.Input<String?>? feedServiceAccount,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Latest timestamp when the transfer was successful for the feed.
  final pulumi.Input<String?>? lastFeedInitiationTime,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The resource name of the feed.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/feeds/{feed}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Whether this feed can be updated or deleted.
  final pulumi.Input<bool?>? readOnly,

  /// Reference ID, this field will contain the legacy id of the feed.
  final pulumi.Input<String?>? referenceId,

  /// Output only. The secret generated for the feed. This is only available when the feed source type is HTTPS_PUSH_AMAZON_KINESIS_FIREHOSE.
  final pulumi.Input<String?>? secret,

  /// The state of the feed (e.g., ACTIVE, INACTIVE).
  final pulumi.Input<String?>? state,

  /// Unique identifier for the feed.
  final pulumi.Input<String?>? uid,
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
      'failureMsg': ?failureMsg,
      'feed': ?feed,
      'feedServiceAccount': ?feedServiceAccount,
      'instance': ?instance,
      'lastFeedInitiationTime': ?lastFeedInitiationTime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'readOnly': ?readOnly,
      'referenceId': ?referenceId,
      'secret': ?secret,
      'state': ?state,
      'uid': ?uid,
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
      failureMsg: pulumi.decodeOptionalInput(
        map['failureMsg'],
        pulumi.decodeString,
      ),
      feed: pulumi.decodeOptionalInput(map['feed'], pulumi.decodeString),
      feedServiceAccount: pulumi.decodeOptionalInput(
        map['feedServiceAccount'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      lastFeedInitiationTime: pulumi.decodeOptionalInput(
        map['lastFeedInitiationTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
