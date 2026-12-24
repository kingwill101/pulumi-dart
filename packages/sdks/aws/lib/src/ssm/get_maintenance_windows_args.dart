// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_maintenance_windows_filter.dart';

/// {@template pulumi_ssm_get_maintenance_windows_get_maintenance_windows_args_doc}
/// Arguments for getMaintenanceWindows.
/// {@endtemplate}
/// {@macro pulumi_ssm_get_maintenance_windows_get_maintenance_windows_args_doc}
class const GetMaintenanceWindowsArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetMaintenanceWindowsFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetMaintenanceWindowsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetMaintenanceWindowsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetMaintenanceWindowsFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
