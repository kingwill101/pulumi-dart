// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spectrum_application_filter.dart';

/// {@template pulumi_index_get_spectrum_application_get_spectrum_application_args_doc}
/// Arguments for getSpectrumApplication.
/// {@endtemplate}
/// {@macro pulumi_index_get_spectrum_application_get_spectrum_application_args_doc}
class const GetSpectrumApplicationArgs({
  /// App identifier.
  final pulumi.Input<String?>? appId,
  final pulumi.Input<GetSpectrumApplicationFilter?>? filter,

  /// Zone identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetSpectrumApplicationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetSpectrumApplicationFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
