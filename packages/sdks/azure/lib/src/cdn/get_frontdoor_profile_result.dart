// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_profile_identity.dart';
import 'get_frontdoor_profile_log_scrubbing_rule.dart';

/// Result data returned by getFrontdoorProfile.
class const GetFrontdoorProfileResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final GetFrontdoorProfileIdentity? identity,

  /// One or more `logScrubbingRule` blocks as defined below.
  final List<GetFrontdoorProfileLogScrubbingRule>? logScrubbingRules,
  final String? name,
  final String? resourceGroupName,

  /// The UUID of the Front Door Profile which will be sent in the HTTP Header as the `X-Azure-FDID` attribute.
  final String? resourceGuid,

  /// Specifies the maximum response timeout in seconds.
  final int? responseTimeoutSeconds,

  /// Specifies the SKU for this Front Door Profile.
  final String? skuName,

  /// Specifies a mapping of Tags assigned to this Front Door Profile.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identity': ?identity?.toMap(),
      'logScrubbingRules': ?switch (logScrubbingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorProfileLogScrubbingRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'resourceGuid': ?resourceGuid,
      'responseTimeoutSeconds': ?responseTimeoutSeconds,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        GetFrontdoorProfileIdentity.fromMap,
      ),
      logScrubbingRules: pulumi.decodeOptional(
        map['logScrubbingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorProfileLogScrubbingRule.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      responseTimeoutSeconds: pulumi.decodeOptional(
        map['responseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
