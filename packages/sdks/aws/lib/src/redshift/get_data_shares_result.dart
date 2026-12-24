// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_shares_data_share.dart';

/// Result data returned by getDataShares.
class const GetDataSharesResult({
  /// An array of all data shares in the current region. See `dataShares` below.
  final List<GetDataSharesDataShare>? dataShares,

  /// AWS region.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataShares': ?switch (dataShares) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDataSharesDataShare, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataShares: pulumi.decodeOptional(
        map['dataShares'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSharesDataShare.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
