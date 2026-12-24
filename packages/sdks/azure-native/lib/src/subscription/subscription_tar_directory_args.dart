// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_directory_request_properties.dart';

/// {@template pulumi_subscription_subscription_tar_directory_args_doc}
/// The set of arguments for SubscriptionTarDirectory.
/// {@endtemplate}
/// {@macro pulumi_subscription_subscription_tar_directory_args_doc}
class const SubscriptionTarDirectoryArgs({
  /// Target Directory request properties.
  final pulumi.Input<TargetDirectoryRequestProperties?>? properties,

  /// Subscription Id.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            TargetDirectoryRequestProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        TargetDirectoryRequestProperties.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
