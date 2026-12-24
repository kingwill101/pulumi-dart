// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_rule.dart';

/// NetworkSecurityGroup resource.
class const NetworkSecurityGroup({
  /// The default security rules of network security group.
  final pulumi.Input<List<SecurityRule>?>? defaultSecurityRules,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// When enabled, flows created from Network Security Group connections will be re-evaluated when rules are updates. Initial enablement will trigger re-evaluation.
  final pulumi.Input<bool?>? flushConnection,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The provisioning state of the public IP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// The resource GUID property of the network security group resource.
  final pulumi.Input<String?>? resourceGuid,

  /// A collection of security rules of the network security group.
  final pulumi.Input<List<SecurityRule>?>? securityRules,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSecurityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRule>,
            List<Map<String, dynamic>>
          >(
            defaultSecurityRules,
            (value) =>
                pulumi.Input.encodeList<SecurityRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'etag': ?etag,
      'flushConnection': ?flushConnection,
      'id': ?id,
      'location': ?location,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRule>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<SecurityRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSecurityRules: pulumi.decodeOptionalInput(
        map['defaultSecurityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRule.fromMap),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      flushConnection: pulumi.decodeOptionalInput(
        map['flushConnection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptionalInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
