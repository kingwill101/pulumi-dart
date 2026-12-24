// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action_export_data.dart';
import 'prevention_discovery_config_action_pub_sub_notification.dart';
import 'prevention_discovery_config_action_tag_resources.dart';

class const PreventionDiscoveryConfigAction({
  /// Export data profiles into a provided location
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigActionExportData?>? exportData,

  /// Publish a message into the Pub/Sub topic.
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigActionPubSubNotification?>?
  pubSubNotification,

  /// Publishes generated data profiles to Google Security Operations. For more information, see [Use Sensitive Data Protection data in context-aware analytics](https://cloud.google.com/chronicle/docs/detection/usecase-dlp-high-risk-user-download).
  final pulumi.Input<Map<String, dynamic>?>? publishToChronicle,

  /// Publish a portion of each profile to Dataplex Universal Catalog with the aspect type Sensitive Data Protection Profile.
  final pulumi.Input<Map<String, dynamic>?>? publishToDataplexCatalog,

  /// Publishes findings to Security Command Center for each data profile.
  final pulumi.Input<Map<String, dynamic>?>? publishToScc,

  /// Tag the profiled resources with the specified tag values.
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigActionTagResources?>?
  tagResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportData':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionExportData,
            Map<String, dynamic>
          >(exportData, (value) => value.toMap()),
      'pubSubNotification':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionPubSubNotification,
            Map<String, dynamic>
          >(pubSubNotification, (value) => value.toMap()),
      'publishToChronicle': ?publishToChronicle,
      'publishToDataplexCatalog': ?publishToDataplexCatalog,
      'publishToScc': ?publishToScc,
      'tagResources':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionTagResources,
            Map<String, dynamic>
          >(tagResources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportData: pulumi.decodeOptionalObjectInput(
        map['exportData'],
        PreventionDiscoveryConfigActionExportData.fromMap,
      ),
      pubSubNotification: pulumi.decodeOptionalObjectInput(
        map['pubSubNotification'],
        PreventionDiscoveryConfigActionPubSubNotification.fromMap,
      ),
      publishToChronicle: pulumi.decodeOptionalInput(
        map['publishToChronicle'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishToDataplexCatalog: pulumi.decodeOptionalInput(
        map['publishToDataplexCatalog'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishToScc: pulumi.decodeOptionalInput(
        map['publishToScc'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      tagResources: pulumi.decodeOptionalObjectInput(
        map['tagResources'],
        PreventionDiscoveryConfigActionTagResources.fromMap,
      ),
    );
  }
}
