// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_expressions.dart';

/// A condition for determining whether a transformation should be applied to a field.
class const GooglePrivacyDlpV2RecordCondition({
  /// An expression.
  final pulumi.Input<GooglePrivacyDlpV2Expressions?>? expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Expressions,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeOptionalObjectInput(
        map['expressions'],
        GooglePrivacyDlpV2Expressions.fromMap,
      ),
    );
  }
}
