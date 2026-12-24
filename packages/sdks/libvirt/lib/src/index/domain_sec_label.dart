// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainSecLabel({
  /// Specifies the base label for the domain's security configuration.
  final pulumi.Input<String?>? baseLabel,

  /// Sets the image label for the domain's security configuration.
  final pulumi.Input<String?>? imageLabel,

  /// Specifies the security label for the domain.
  final pulumi.Input<String?>? label,

  /// Configures the model for the domain's security label.
  final pulumi.Input<String?>? model,

  /// Controls if the domain's security label should be relabeled.
  final pulumi.Input<String?>? relabel,

  /// Sets the type of the security label for the domain.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseLabel': ?baseLabel,
      'imageLabel': ?imageLabel,
      'label': ?label,
      'model': ?model,
      'relabel': ?relabel,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseLabel: pulumi.decodeOptionalInput(
        map['baseLabel'],
        pulumi.decodeString,
      ),
      imageLabel: pulumi.decodeOptionalInput(
        map['imageLabel'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      relabel: pulumi.decodeOptionalInput(map['relabel'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
