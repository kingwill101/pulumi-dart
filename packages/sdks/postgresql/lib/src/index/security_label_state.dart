// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityLabel resources.
class const SecurityLabelState({
  /// The value of the security label.
  final pulumi.Input<String?>? label,

  /// The name of the provider with which this label is to be associated.
  final pulumi.Input<String?>? labelProvider,

  /// The name of the object to be labeled. Names of objects that reside in schemas (tables, functions, etc.) can be schema-qualified.
  final pulumi.Input<String?>? objectName,

  /// The PostgreSQL object type to apply this security label to.
  final pulumi.Input<String?>? objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
      'labelProvider': ?labelProvider,
      'objectName': ?objectName,
      'objectType': ?objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      labelProvider: pulumi.decodeOptionalInput(
        map['labelProvider'],
        pulumi.decodeString,
      ),
      objectName: pulumi.decodeOptionalInput(
        map['objectName'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeOptionalInput(
        map['objectType'],
        pulumi.decodeString,
      ),
    );
  }
}
