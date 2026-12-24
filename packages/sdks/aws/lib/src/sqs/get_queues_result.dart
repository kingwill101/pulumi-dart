// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQueues.
class const GetQueuesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? queueNamePrefix,

  /// A list of queue URLs.
  final List<String>? queueUrls,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'queueNamePrefix': ?queueNamePrefix,
      'queueUrls': ?queueUrls,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      queueNamePrefix: pulumi.decodeOptional(
        map['queueNamePrefix'],
        pulumi.decodeString,
      ),
      queueUrls: pulumi.decodeOptional(
        map['queueUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
