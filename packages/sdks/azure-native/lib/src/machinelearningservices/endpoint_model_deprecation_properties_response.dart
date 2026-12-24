// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointModelDeprecationPropertiesResponse({
  /// The datetime of deprecation of the fineTune Model.
  final pulumi.Input<String?>? fineTune,

  /// The datetime of deprecation of the inference Model.
  final pulumi.Input<String?>? inference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fineTune': ?fineTune, 'inference': ?inference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fineTune: pulumi.decodeOptionalInput(
        map['fineTune'],
        pulumi.decodeString,
      ),
      inference: pulumi.decodeOptionalInput(
        map['inference'],
        pulumi.decodeString,
      ),
    );
  }
}
