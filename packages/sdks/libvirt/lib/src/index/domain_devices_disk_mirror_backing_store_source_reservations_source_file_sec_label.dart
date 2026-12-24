// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceFileSecLabel({
  /// Configures the label for the security attributes of the UNIX domain socket.
  final pulumi.Input<String?>? label,

  /// Determines whether to skip the label check for the security label in the UNIX socket.
  final pulumi.Input<String?>? labelSkip,

  /// Sets the model type for the security label in the UNIX domain socket configuration.
  final pulumi.Input<String?>? model,

  /// Enables or disables relabeling for the security label in the UNIX domain socket.
  final pulumi.Input<String?>? relabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
      'labelSkip': ?labelSkip,
      'model': ?model,
      'relabel': ?relabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      labelSkip: pulumi.decodeOptionalInput(
        map['labelSkip'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      relabel: pulumi.decodeOptionalInput(map['relabel'], pulumi.decodeString),
    );
  }
}
