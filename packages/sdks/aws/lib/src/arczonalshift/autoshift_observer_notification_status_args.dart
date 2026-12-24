// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_arczonalshift_autoshift_observer_notification_status_autoshift_observer_notification_status_args_doc}
/// The set of arguments for AutoshiftObserverNotificationStatus.
/// {@endtemplate}
/// {@macro pulumi_arczonalshift_autoshift_observer_notification_status_autoshift_observer_notification_status_args_doc}
class const AutoshiftObserverNotificationStatusArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Autoshift observer notification status. Valid values are `ENABLED` or `DISABLED`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
