// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maximum_execution_frequency_enum_value_response.dart';

/// Definition of ConfigSnapshotDeliveryProperties
class const ConfigSnapshotDeliveryPropertiesResponse({
  /// &lt;p&gt;The frequency with which Config delivers configuration snapshots.&lt;/p&gt;
  final pulumi.Input<MaximumExecutionFrequencyEnumValueResponse?>?
  deliveryFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryFrequency':
          ?pulumi.Input.mapOptionalInputValue<
            MaximumExecutionFrequencyEnumValueResponse,
            Map<String, dynamic>
          >(deliveryFrequency, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryFrequency: pulumi.decodeOptionalObjectInput(
        map['deliveryFrequency'],
        MaximumExecutionFrequencyEnumValueResponse.fromMap,
      ),
    );
  }
}
