// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesSoundAudio({
  /// This field sets the identifier for the audio configuration in the sound device of the domain.
  required final pulumi.Input<double> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeNumber));
  }
}
