// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_type_description_response.dart';

/// Result data returned by listAccountChannelTypes.
class const ListAccountChannelTypesResult({
  /// Channel descriptions
  final List<ChannelTypeDescriptionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ChannelTypeDescriptionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelTypeDescriptionResponse.fromMap,
        ),
      ),
    );
  }
}
