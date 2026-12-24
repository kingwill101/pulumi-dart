// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_kind_application_template_component_composite_ref.dart';

class const UnitKindApplicationTemplateComponent({
  /// Name of the component in the composite ApplicationTemplate (the root
  /// module ID, e.g. a composite component ID or `native-components`).
  final pulumi.Input<String?>? component,

  /// Reference to the composite ApplicationTemplate.
  /// Structure is documented below.
  final pulumi.Input<UnitKindApplicationTemplateComponentCompositeRef?>?
  compositeRef,

  /// Revision of the component. If the component does not have a revision,
  /// this is the revision of the composite ApplicationTemplate.
  final pulumi.Input<String?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': ?component,
      'compositeRef':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindApplicationTemplateComponentCompositeRef,
            Map<String, dynamic>
          >(compositeRef, (value) => value.toMap()),
      'revision': ?revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeOptionalInput(
        map['component'],
        pulumi.decodeString,
      ),
      compositeRef: pulumi.decodeOptionalObjectInput(
        map['compositeRef'],
        UnitKindApplicationTemplateComponentCompositeRef.fromMap,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
    );
  }
}
