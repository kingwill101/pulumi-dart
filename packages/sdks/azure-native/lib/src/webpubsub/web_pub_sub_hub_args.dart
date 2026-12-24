// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_pub_sub_hub_properties.dart';

/// {@template pulumi_webpubsub_web_pub_sub_hub_args_doc}
/// The set of arguments for WebPubSubHub.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_hub_args_doc}
class const WebPubSubHubArgs({
  /// The hub name.
  final pulumi.Input<String?>? hubName,

  /// Properties of a hub.
  required final pulumi.Input<WebPubSubHubProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': ?hubName,
      'properties':
          pulumi.Input.mapInputValue<
            WebPubSubHubProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeOptionalInput(map['hubName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        WebPubSubHubProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
