// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceDataStoreFormatMetadataCacheMaxSize({
  /// Specifies the unit for the maximum size of the metadata cache in the data store format.
  final pulumi.Input<String?>? unit,

  /// Sets the value for the maximum size of the metadata cache in the data store format configuration.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unit': ?unit, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
