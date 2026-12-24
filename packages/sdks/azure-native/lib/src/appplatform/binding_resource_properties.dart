// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Binding resource properties payload
class const BindingResourceProperties({
  /// Binding parameters of the Binding resource
  final pulumi.Input<Map<String, String>?>? bindingParameters,

  /// The key of the bound resource
  final pulumi.Input<String?>? key,

  /// The Azure resource id of the bound resource
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingParameters': ?bindingParameters,
      'key': ?key,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingParameters: pulumi.decodeOptionalInput(
        map['bindingParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
