// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_apns_credential.dart';
import 'hub_browser_credential.dart';
import 'hub_gcm_credential.dart';

/// {@template pulumi_notificationhub_hub_hub_args_doc}
/// The set of arguments for Hub.
/// {@endtemplate}
/// {@macro pulumi_notificationhub_hub_hub_args_doc}
class const HubArgs({
  /// A `apnsCredential` block as defined below.
  ///
  /// &gt; **Note:** Removing the `apnsCredential` block will currently force a recreation of this resource [due to this bug in the Azure SDK for Go](https://github.com/Azure/azure-sdk-for-go/issues/2246) - we'll remove this limitation when the SDK bug is fixed.
  final pulumi.Input<HubApnsCredential?>? apnsCredential,

  /// A `browserCredential` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<HubBrowserCredential?>? browserCredential,

  /// A `gcmCredential` block as defined below.
  ///
  /// &gt; **Note:** Removing the `gcmCredential` block will currently force a recreation of this resource [due to this bug in the Azure SDK for Go](https://github.com/Azure/azure-sdk-for-go/issues/2246) - we'll remove this limitation when the SDK bug is fixed.
  final pulumi.Input<HubGcmCredential?>? gcmCredential,

  /// The Azure Region in which this Notification Hub Namespace exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name to use for this Notification Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Notification Hub Namespace in which to create this Notification Hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the Resource Group in which the Notification Hub Namespace exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            HubApnsCredential,
            Map<String, dynamic>
          >(apnsCredential, (value) => value.toMap()),
      'browserCredential':
          ?pulumi.Input.mapOptionalInputValue<
            HubBrowserCredential,
            Map<String, dynamic>
          >(browserCredential, (value) => value.toMap()),
      'gcmCredential':
          ?pulumi.Input.mapOptionalInputValue<
            HubGcmCredential,
            Map<String, dynamic>
          >(gcmCredential, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apnsCredential: pulumi.decodeOptionalObjectInput(
        map['apnsCredential'],
        HubApnsCredential.fromMap,
      ),
      browserCredential: pulumi.decodeOptionalObjectInput(
        map['browserCredential'],
        HubBrowserCredential.fromMap,
      ),
      gcmCredential: pulumi.decodeOptionalObjectInput(
        map['gcmCredential'],
        HubGcmCredential.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
