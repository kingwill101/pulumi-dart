// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostname_filter.dart';

/// {@template pulumi_index_get_custom_hostname_get_custom_hostname_args_doc}
/// Arguments for getCustomHostname.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_hostname_get_custom_hostname_args_doc}
class const GetCustomHostnameArgs({
  /// Custom hostname identifier tag.
  final pulumi.Input<String?>? customHostnameId,
  final pulumi.Input<GetCustomHostnameFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHostnameId': ?customHostnameId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetCustomHostnameFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHostnameId: pulumi.decodeOptionalInput(
        map['customHostnameId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetCustomHostnameFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
