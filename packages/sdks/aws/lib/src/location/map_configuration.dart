// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MapConfiguration({
  /// Specifies the map style selected from an available data provider. Valid values can be found in the [Location Service CreateMap API Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_CreateMap.html).
  required final pulumi.Input<String> style,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'style': style};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(style: pulumi.decodeInput(map['style'], pulumi.decodeString));
  }
}
