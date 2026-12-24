// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_connectors_get_magic_transit_connectors_args_doc}
/// Arguments for getMagicTransitConnectors.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_connectors_get_magic_transit_connectors_args_doc}
class const GetMagicTransitConnectorsArgs({
  required final pulumi.Input<String> accountId,

  /// Filter connectors by device type.
  /// Available values: "MANAGED", "LICENSED".
  final pulumi.Input<String?>? deviceType,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'deviceType': ?deviceType,
      'maxItems': ?maxItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      deviceType: pulumi.decodeOptionalInput(
        map['deviceType'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
