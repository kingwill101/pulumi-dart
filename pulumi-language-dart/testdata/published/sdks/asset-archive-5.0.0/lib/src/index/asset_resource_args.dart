// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_asset_resource_args_doc}
/// The set of arguments for AssetResource.
/// {@endtemplate}
/// {@macro pulumi_index_asset_resource_args_doc}
class const AssetResourceArgs({
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], (value) => value),
    );
  }
}
