// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_enabled_standards_standards_subscription.dart';

/// Result data returned by getEnabledStandards.
class const GetEnabledStandardsResult({
  final String? region,
  final List<String>? standardsSubscriptionArns,

  /// List of controls that apply to the specified standard. See below for details.
  final List<GetEnabledStandardsStandardsSubscription>? standardsSubscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'standardsSubscriptionArns': ?standardsSubscriptionArns,
      'standardsSubscriptions': ?switch (standardsSubscriptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEnabledStandardsStandardsSubscription,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      standardsSubscriptionArns: pulumi.decodeOptional(
        map['standardsSubscriptionArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      standardsSubscriptions: pulumi.decodeOptional(
        map['standardsSubscriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnabledStandardsStandardsSubscription.fromMap,
        ),
      ),
    );
  }
}
