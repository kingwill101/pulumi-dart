// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_service_principals_get_service_principals_args_doc}
/// Arguments for getServicePrincipals.
/// {@endtemplate}
/// {@macro pulumi_index_get_service_principals_get_service_principals_args_doc}
class const GetServicePrincipalsArgs({
  /// A list of client IDs of the applications associated with the service principals.
  final pulumi.Input<List<String>?>? clientIds,

  /// A list of display names of the applications associated with the service principals.
  final pulumi.Input<List<String>?>? displayNames,

  /// Ignore missing service principals and return all service principals that are found. The data source will still fail if no service principals are found. Defaults to false.
  final pulumi.Input<bool?>? ignoreMissing,

  /// The object IDs of the service principals.
  final pulumi.Input<List<String>?>? objectIds,

  /// When `true`, the data source will return all service principals. Cannot be used with `ignoreMissing`. Defaults to false.
  ///
  /// &gt; Either `returnAll`, or one of `clientIds`, `displayNames` or `objectIds` must be specified. These _may_ be specified as an empty list, in which case no results will be returned.
  final pulumi.Input<bool?>? returnAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIds': ?clientIds,
      'displayNames': ?displayNames,
      'ignoreMissing': ?ignoreMissing,
      'objectIds': ?objectIds,
      'returnAll': ?returnAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIds: pulumi.decodeOptionalInput(
        map['clientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayNames: pulumi.decodeOptionalInput(
        map['displayNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoreMissing: pulumi.decodeOptionalInput(
        map['ignoreMissing'],
        pulumi.decodeBool,
      ),
      objectIds: pulumi.decodeOptionalInput(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      returnAll: pulumi.decodeOptionalInput(
        map['returnAll'],
        pulumi.decodeBool,
      ),
    );
  }
}
