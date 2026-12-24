// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_subscription_get_subscription_tar_directory_args_doc}
/// Arguments for getSubscriptionTarDirectory.
/// {@endtemplate}
/// {@macro pulumi_subscription_get_subscription_tar_directory_args_doc}
class const GetSubscriptionTarDirectoryArgs({
  /// Subscription Id.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subscriptionId': ?subscriptionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
