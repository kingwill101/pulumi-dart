// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesIommUseDriverGranule({
  final pulumi.Input<String?>? mode,
  final pulumi.Input<double?>? size,
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'size': ?size, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
