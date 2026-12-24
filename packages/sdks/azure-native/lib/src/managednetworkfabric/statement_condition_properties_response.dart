// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route policy statement condition properties.
class StatementConditionPropertiesResponse {
  /// List of IP Community resource IDs.
  final pulumi.Input<List<String>?>? ipCommunityIds;

  /// List of IP Extended Community resource IDs.
  final pulumi.Input<List<String>?>? ipExtendedCommunityIds;

  /// Arm Resource Id of IpPrefix.
  final pulumi.Input<String?>? ipPrefixId;

  /// Type of the condition used.
  final pulumi.Input<String?>? type;

  /// Creates a new [StatementConditionPropertiesResponse].
  /// [ipCommunityIds] List of IP Community resource IDs.
  /// [ipExtendedCommunityIds] List of IP Extended Community resource IDs.
  /// [ipPrefixId] Arm Resource Id of IpPrefix.
  /// [type] Type of the condition used.
  new({
    this.ipCommunityIds,
    this.ipExtendedCommunityIds,
    this.ipPrefixId,
    pulumi.Input<String?>? type,
  }) : type = type ?? pulumi.Input.fromValue('Or');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCommunityIds': ?ipCommunityIds,
      'ipExtendedCommunityIds': ?ipExtendedCommunityIds,
      'ipPrefixId': ?ipPrefixId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCommunityIds: pulumi.decodeOptionalInput(
        map['ipCommunityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipExtendedCommunityIds: pulumi.decodeOptionalInput(
        map['ipExtendedCommunityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipPrefixId: pulumi.decodeOptionalInput(
        map['ipPrefixId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
