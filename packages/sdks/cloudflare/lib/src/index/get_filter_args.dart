// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_filter_filter.dart';

/// {@template pulumi_index_get_filter_get_filter_args_doc}
/// Arguments for getFilter.
/// {@endtemplate}
/// {@macro pulumi_index_get_filter_get_filter_args_doc}
class const GetFilterArgs({
  final pulumi.Input<GetFilterFilter?>? filter,

  /// The unique identifier of the filter.
  final pulumi.Input<String?>? filterId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetFilterFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'filterId': ?filterId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetFilterFilter.fromMap,
      ),
      filterId: pulumi.decodeOptionalInput(
        map['filterId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
