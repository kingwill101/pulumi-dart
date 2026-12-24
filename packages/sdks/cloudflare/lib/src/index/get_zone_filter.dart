// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_filter_account.dart';

class const GetZoneFilter({
  final pulumi.Input<GetZoneFilterAccount?>? account,

  /// Direction to order zones.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Whether to match all search requirements or at least one (any).
  /// Available values: "any", "all".
  required final pulumi.Input<String> match,

  /// A domain name. Optional filter operators can be provided to extend refine the search:
  /// * `equal` (default)
  /// * `notEqual`
  /// * `startsWith`
  /// * `endsWith`
  /// * `contains`
  /// * `startsWithCaseSensitive`
  /// * `endsWithCaseSensitive`
  /// * `containsCaseSensitive`
  final pulumi.Input<String?>? name,

  /// Field to order zones by.
  /// Available values: "name", "status", "account.id", "account.name", "plan.id".
  final pulumi.Input<String?>? order,

  /// Specify a zone status to filter by.
  /// Available values: "initializing", "pending", "active", "moved".
  final pulumi.Input<String?>? status,

  /// Zone types to filter by. Multiple types can be specified as a comma-separated list (e.g., ?type=full,partial,secondary). When this parameter is not provided, zones with type "internal" are excluded from the results.
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account':
          ?pulumi.Input.mapOptionalInputValue<
            GetZoneFilterAccount,
            Map<String, dynamic>
          >(account, (value) => value.toMap()),
      'direction': ?direction,
      'match': match,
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
        GetZoneFilterAccount.fromMap,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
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
