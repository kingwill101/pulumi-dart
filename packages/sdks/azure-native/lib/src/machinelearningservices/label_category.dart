// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_class.dart';

/// Label category definition
class LabelCategory {
  /// Dictionary of label classes in this category.
  final pulumi.Input<Map<String, LabelClass>?>? classes;

  /// Display name of the label category.
  final pulumi.Input<String?>? displayName;

  /// Indicates whether it is allowed to select multiple classes in this category.
  final pulumi.Input<dynamic>? multiSelect;

  /// Creates a new [LabelCategory].
  /// [classes] Dictionary of label classes in this category.
  /// [displayName] Display name of the label category.
  /// [multiSelect] Indicates whether it is allowed to select multiple classes in this category.
  new({this.classes, this.displayName, pulumi.Input<dynamic>? multiSelect})
    : multiSelect = multiSelect ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classes':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, LabelClass>,
            Map<String, Map<String, dynamic>>
          >(
            classes,
            (value) =>
                pulumi.Input.encodeMapValues<LabelClass, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'displayName': ?displayName,
      'multiSelect': ?multiSelect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classes: pulumi.decodeOptionalInput(
        map['classes'],
        (value) => pulumi.decodeObjectMap(value, LabelClass.fromMap),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      multiSelect: pulumi.decodeOptionalInput(
        map['multiSelect'],
        (value) => value,
      ),
    );
  }
}
