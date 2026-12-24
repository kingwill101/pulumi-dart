// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionJobTriggerInspectJobActionDeidentifyTransformationConfig({
  /// If this template is specified, it will serve as the default de-identify template.
  final pulumi.Input<String?>? deidentifyTemplate,

  /// If this template is specified, it will serve as the de-identify template for images.
  final pulumi.Input<String?>? imageRedactTemplate,

  /// If this template is specified, it will serve as the de-identify template for structured content such as delimited files and tables.
  final pulumi.Input<String?>? structuredDeidentifyTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentifyTemplate': ?deidentifyTemplate,
      'imageRedactTemplate': ?imageRedactTemplate,
      'structuredDeidentifyTemplate': ?structuredDeidentifyTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentifyTemplate: pulumi.decodeOptionalInput(
        map['deidentifyTemplate'],
        pulumi.decodeString,
      ),
      imageRedactTemplate: pulumi.decodeOptionalInput(
        map['imageRedactTemplate'],
        pulumi.decodeString,
      ),
      structuredDeidentifyTemplate: pulumi.decodeOptionalInput(
        map['structuredDeidentifyTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
