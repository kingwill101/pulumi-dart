// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zones_account.dart';

/// {@template pulumi_index_get_zones_get_zones_args_doc}
/// Arguments for getZones.
/// {@endtemplate}
/// {@macro pulumi_index_get_zones_get_zones_args_doc}
class const GetZonesArgs({
  final pulumi.Input<GetZonesAccount?>? account,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<String?>? match,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? status,
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account':
          ?pulumi.Input.mapOptionalInputValue<
            GetZonesAccount,
            Map<String, dynamic>
          >(account, (value) => value.toMap()),
      'direction': ?direction,
      'match': ?match,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
      'status': ?status,
      'types': ?types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalObjectInput(
        map['account'],
        GetZonesAccount.fromMap,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
