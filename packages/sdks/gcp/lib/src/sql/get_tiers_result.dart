// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tiers_tier.dart';

/// Result data returned by getTiers.
class const GetTiersResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,

  /// A list of all available machine types (tiers) for project. Each contains:
  final List<GetTiersTier>? tiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'project': ?project,
      'tiers': ?switch (tiers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTiersTier, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      tiers: pulumi.decodeOptional(
        map['tiers'],
        (value) => pulumi.decodeObjectList(value, GetTiersTier.fromMap),
      ),
    );
  }
}
