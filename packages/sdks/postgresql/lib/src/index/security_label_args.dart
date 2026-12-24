// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_security_label_security_label_args_doc}
/// The set of arguments for SecurityLabel.
/// {@endtemplate}
/// {@macro pulumi_index_security_label_security_label_args_doc}
class const SecurityLabelArgs({
  /// The value of the security label.
  required final pulumi.Input<String> label,

  /// The name of the provider with which this label is to be associated.
  required final pulumi.Input<String> labelProvider,

  /// The name of the object to be labeled. Names of objects that reside in schemas (tables, functions, etc.) can be schema-qualified.
  required final pulumi.Input<String> objectName,

  /// The PostgreSQL object type to apply this security label to.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': label,
      'labelProvider': labelProvider,
      'objectName': objectName,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      labelProvider: pulumi.decodeInput(
        map['labelProvider'],
        pulumi.decodeString,
      ),
      objectName: pulumi.decodeInput(map['objectName'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
