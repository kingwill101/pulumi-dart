// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_internal_view_filter_name.dart';

class const GetAccountDnsSettingsInternalViewFilter({
  /// Direction to order DNS views in.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Whether to match all search requirements or at least one (any). If set to `all`, acts like a logical AND between filters. If set to `any`, acts like a logical OR instead.
  /// Available values: "any", "all".
  required final pulumi.Input<String> match,
  final pulumi.Input<GetAccountDnsSettingsInternalViewFilterName?>? name,

  /// Field to order DNS views by.
  /// Available values: "name", "created*on", "modified*on".
  final pulumi.Input<String?>? order,

  /// A zone ID that exists in the zones list for the view.
  final pulumi.Input<String?>? zoneId,

  /// A zone name that exists in the zones list for the view.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'match': match,
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccountDnsSettingsInternalViewFilterName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'order': ?order,
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        GetAccountDnsSettingsInternalViewFilterName.fromMap,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
