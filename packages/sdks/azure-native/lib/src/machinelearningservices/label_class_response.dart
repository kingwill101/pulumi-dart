// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Label class definition
class const LabelClassResponse({
  /// Display name of the label class.
  final pulumi.Input<String?>? displayName,

  /// Dictionary of subclasses of the label class.
  final pulumi.Input<Map<String, LabelClassResponse>?>? subclasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'subclasses':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, LabelClassResponse>,
            Map<String, Map<String, dynamic>>
          >(
            subclasses,
            (value) =>
                pulumi.Input.encodeMapValues<
                  LabelClassResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      subclasses: pulumi.decodeOptionalInput(
        map['subclasses'],
        (value) => pulumi.decodeObjectMap(value, LabelClassResponse.fromMap),
      ),
    );
  }
}
