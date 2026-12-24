// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_address_map_get_address_map_args_doc}
/// Arguments for getAddressMap.
/// {@endtemplate}
/// {@macro pulumi_index_get_address_map_get_address_map_args_doc}
class const GetAddressMapArgs({
  /// Identifier of a Cloudflare account.
  final pulumi.Input<String?>? accountId,

  /// Identifier of an Address Map.
  required final pulumi.Input<String> addressMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'addressMapId': addressMapId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      addressMapId: pulumi.decodeInput(
        map['addressMapId'],
        pulumi.decodeString,
      ),
    );
  }
}
