// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceUpstreamEndpoint({
  /// The categories to match on, or `*` for all.
  required final pulumi.Input<List<String>> categoryPatterns,

  /// The events to match on, or `*` for all.
  required final pulumi.Input<List<String>> eventPatterns,

  /// The hubs to match on, or `*` for all.
  required final pulumi.Input<List<String>> hubPatterns,

  /// The upstream URL Template. This can be a url or a template such as `http://host.com/{hub}/api/{category}/{event}`.
  required final pulumi.Input<String> urlTemplate,

  /// Specifies the Managed Identity IDs to be assigned to this signalR upstream setting by using resource uuid as both system assigned and user assigned identity is supported.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoryPatterns': categoryPatterns,
      'eventPatterns': eventPatterns,
      'hubPatterns': hubPatterns,
      'urlTemplate': urlTemplate,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoryPatterns: pulumi.decodeInput(
        map['categoryPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eventPatterns: pulumi.decodeInput(
        map['eventPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hubPatterns: pulumi.decodeInput(
        map['hubPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urlTemplate: pulumi.decodeInput(map['urlTemplate'], pulumi.decodeString),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
