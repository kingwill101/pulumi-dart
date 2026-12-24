// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resourcehealth_list_security_advisory_impacted_resource_by_subscription_id_and_event_id_args_doc}
/// Arguments for listSecurityAdvisoryImpactedResourceBySubscriptionIdAndEventId.
/// {@endtemplate}
/// {@macro pulumi_resourcehealth_list_security_advisory_impacted_resource_by_subscription_id_and_event_id_args_doc}
class const ListSecurityAdvisoryImpactedResourceBySubscriptionIdAndEventIdArgs({
  /// Event Id which uniquely identifies ServiceHealth event.
  required final pulumi.Input<String> eventTrackingId,

  /// The filter to apply on the operation. For more information please see https://docs.microsoft.com/en-us/rest/api/apimanagement/apis?redirectedfrom=MSDN
  final pulumi.Input<String?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTrackingId': eventTrackingId,
      'filter': ?filter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTrackingId: pulumi.decodeInput(
        map['eventTrackingId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
    );
  }
}
