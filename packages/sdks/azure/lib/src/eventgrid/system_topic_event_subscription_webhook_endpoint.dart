// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionWebhookEndpoint({
  /// The Azure Active Directory Application ID or URI to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? activeDirectoryAppIdOrUri,

  /// The Azure Active Directory Tenant ID to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? activeDirectoryTenantId,

  /// The base url of the webhook where the Event Subscription will receive events.
  final pulumi.Input<String?>? baseUrl,

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch,

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes,

  /// Specifies the url of the webhook where the Event Subscription will receive events.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryAppIdOrUri': ?activeDirectoryAppIdOrUri,
      'activeDirectoryTenantId': ?activeDirectoryTenantId,
      'baseUrl': ?baseUrl,
      'maxEventsPerBatch': ?maxEventsPerBatch,
      'preferredBatchSizeInKilobytes': ?preferredBatchSizeInKilobytes,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryAppIdOrUri: pulumi.decodeOptionalInput(
        map['activeDirectoryAppIdOrUri'],
        pulumi.decodeString,
      ),
      activeDirectoryTenantId: pulumi.decodeOptionalInput(
        map['activeDirectoryTenantId'],
        pulumi.decodeString,
      ),
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      maxEventsPerBatch: pulumi.decodeOptionalInput(
        map['maxEventsPerBatch'],
        pulumi.decodeInt,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
