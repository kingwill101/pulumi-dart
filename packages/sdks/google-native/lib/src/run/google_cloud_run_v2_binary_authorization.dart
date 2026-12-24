// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Binary Authorization feature.
class const GoogleCloudRunV2BinaryAuthorization({
  /// If present, indicates to use Breakglass using this justification. If use_default is False, then it must be empty. For more information on breakglass, see https://cloud.google.com/binary-authorization/docs/using-breakglass
  final pulumi.Input<String?>? breakglassJustification,

  /// If True, indicates to use the default project's binary authorization policy. If False, binary authorization will be disabled.
  final pulumi.Input<bool?>? useDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'breakglassJustification': ?breakglassJustification,
      'useDefault': ?useDefault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      breakglassJustification: pulumi.decodeOptionalInput(
        map['breakglassJustification'],
        pulumi.decodeString,
      ),
      useDefault: pulumi.decodeOptionalInput(
        map['useDefault'],
        pulumi.decodeBool,
      ),
    );
  }
}
