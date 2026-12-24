// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_base_alert_config_error_enum_list_filter_type.dart';

/// List of error enums for alerts.
class const EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList({
  final pulumi.Input<List<String>?>? enumStrings,
  final pulumi.Input<
    EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType?
  >?
  filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enumStrings': ?enumStrings,
      'filterType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType,
            String
          >(filterType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enumStrings: pulumi.decodeOptionalInput(
        map['enumStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterType: pulumi.decodeEnumOptionalInput(
        map['filterType'],
        EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType
            .fromValue,
      ),
    );
  }
}
