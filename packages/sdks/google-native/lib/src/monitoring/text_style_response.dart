// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties that determine how the title and content are styled
class const TextStyleResponse({
  /// The background color as a hex string. "#RRGGBB" or "#RGB"
  required final pulumi.Input<String> backgroundColor,

  /// Font sizes for both the title and content. The title will still be larger relative to the content.
  required final pulumi.Input<String> fontSize,

  /// The horizontal alignment of both the title and content
  required final pulumi.Input<String> horizontalAlignment,

  /// The amount of padding around the widget
  required final pulumi.Input<String> padding,

  /// The pointer location for this widget (also sometimes called a "tail")
  required final pulumi.Input<String> pointerLocation,

  /// The text color as a hex string. "#RRGGBB" or "#RGB"
  required final pulumi.Input<String> textColor,

  /// The vertical alignment of both the title and content
  required final pulumi.Input<String> verticalAlignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor': backgroundColor,
      'fontSize': fontSize,
      'horizontalAlignment': horizontalAlignment,
      'padding': padding,
      'pointerLocation': pointerLocation,
      'textColor': textColor,
      'verticalAlignment': verticalAlignment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      fontSize: pulumi.decodeInput(map['fontSize'], pulumi.decodeString),
      horizontalAlignment: pulumi.decodeInput(
        map['horizontalAlignment'],
        pulumi.decodeString,
      ),
      padding: pulumi.decodeInput(map['padding'], pulumi.decodeString),
      pointerLocation: pulumi.decodeInput(
        map['pointerLocation'],
        pulumi.decodeString,
      ),
      textColor: pulumi.decodeInput(map['textColor'], pulumi.decodeString),
      verticalAlignment: pulumi.decodeInput(
        map['verticalAlignment'],
        pulumi.decodeString,
      ),
    );
  }
}
