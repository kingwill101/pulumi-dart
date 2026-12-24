// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_value_response.dart';

/// Definition for extended entitlement parameters.
class const GoogleCloudChannelV1ParameterResponse({
  /// Specifies whether this parameter is allowed to be changed. For example, for a Google Workspace Business Starter entitlement in commitment plan, num_units is editable when entitlement is active.
  required final pulumi.Input<bool> editable,

  /// Name of the parameter.
  required final pulumi.Input<String> name,

  /// Value of the parameter.
  required final pulumi.Input<GoogleCloudChannelV1ValueResponse> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': editable,
      'name': name,
      'value':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1ValueResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editable: pulumi.decodeInput(map['editable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        GoogleCloudChannelV1ValueResponse.fromMap,
      ),
    );
  }
}
