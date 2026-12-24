// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_application_template_component_composite_ref.dart';

class const ReleaseApplicationTemplateComponent({
  /// (Output)
  /// Name of the component in the composite ApplicationTemplate.
  final pulumi.Input<String?>? component,

  /// (Output)
  /// Reference to the composite ApplicationTemplate.
  /// Structure is documented below.
  final pulumi.Input<List<ReleaseApplicationTemplateComponentCompositeRef>?>?
  compositeReves,

  /// (Output)
  /// Revision of the ApplicationTemplate.
  final pulumi.Input<String?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': ?component,
      'compositeReves':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReleaseApplicationTemplateComponentCompositeRef>,
            List<Map<String, dynamic>>
          >(
            compositeReves,
            (value) =>
                pulumi.Input.encodeList<
                  ReleaseApplicationTemplateComponentCompositeRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revision': ?revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeOptionalInput(
        map['component'],
        pulumi.decodeString,
      ),
      compositeReves: pulumi.decodeOptionalInput(
        map['compositeReves'],
        (value) => pulumi.decodeObjectList(
          value,
          ReleaseApplicationTemplateComponentCompositeRef.fromMap,
        ),
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
    );
  }
}
