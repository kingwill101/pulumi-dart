// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_value.dart';

/// Definition for extended entitlement parameters.
class const GoogleCloudChannelV1Parameter({
  /// Name of the parameter.
  final pulumi.Input<String?>? name,

  /// Value of the parameter.
  final pulumi.Input<GoogleCloudChannelV1Value?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1Value,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        GoogleCloudChannelV1Value.fromMap,
      ),
    );
  }
}
