// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceSlicesSlice({
  /// Sets the offset for the specific slice in the mirror source configuration.
  required final pulumi.Input<double> offset,

  /// Configures the size of the slice in the mirror source.
  required final pulumi.Input<double> size,

  /// Specifies the type of the slice in the mirror source configuration.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offset': offset, 'size': size, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offset: pulumi.decodeInput(map['offset'], pulumi.decodeNumber),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
